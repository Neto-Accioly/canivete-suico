#requires -Version 5.1
$repo=Split-Path -Parent $PSScriptRoot
. (Join-Path $PSScriptRoot 'TestSupport.ps1')
Import-QAFunctions (Join-Path $repo 'scripts\fila.ps1') 'QaFila'
$catalog=Get-Content (Join-Path $repo 'config\ferramentas.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$items=@($catalog.ferramentas | Where-Object nome -in @('Git','VS Code'))
$wg=@{Disponivel=$true;Caminho='fixture-winget'}

Describe 'Fila sequencial isolada' {
    BeforeEach {
        Mock Write-Host {} -ModuleName QaFila
        Mock Get-PlanoFilaAtual {
            param($Item,$WinGet)
            [PSCustomObject]@{Item=$Item;Estado=[PSCustomObject]@{Instalacao='NAO LOCALIZADA';Instalada='-';Disponivel='-'};
                Deteccao=[PSCustomObject]@{Status='NAO LOCALIZADA';Evidencias=@()};Plano=[PSCustomObject]@{Acao='INSTALAR';Motivo='Fixture'}}
        } -ModuleName QaFila
        Mock Confirm-AcaoFila {$true} -ModuleName QaFila
        Mock Invoke-MetadadosFila { [PSCustomObject]@{Codigo=0;Versao='1.2.3';Texto='Termos ficticios 1.2.3'} } -ModuleName QaFila
        Mock Invoke-PacoteFila { [PSCustomObject]@{Codigo=0;Erro=''} } -ModuleName QaFila
        Mock Get-VerificacaoFila {$true} -ModuleName QaFila
    }
    It 'FILA-001 simulacao multipla nunca confirma nem instala' {
        $r=QaFila\Invoke-FilaPreparacao $items $wg
        $r.Ferramentas.Count | Should Be 2
        @($r.Ferramentas | Where-Object Status -eq 'SIMULACAO').Count | Should Be 2
        Assert-MockCalled Invoke-PacoteFila -ModuleName QaFila -Times 0 -Exactly -Scope It
        Assert-MockCalled Confirm-AcaoFila -ModuleName QaFila -Times 0 -Exactly -Scope It
    }
    It 'FILA-002 automatico fixa versao ID fonte e evita upgrade' {
        $args=@(QaFila\Get-ArgumentosFila $items[0] AUTOMATICO '1.2.3')
        ($args -join ' ') | Should Match '--silent.*--no-upgrade.*--skip-dependencies'
        ($args -join ' ') | Should Match '--version 1.2.3'
        ($args -join ' ') | Should Not Match '--force|--all|--accept-source'
    }
    It 'FILA-003 interativo usa assistente sem parametro silent' {
        $args=@(QaFila\Get-ArgumentosFila $items[0] INTERATIVO '1.2.3')
        ($args -contains '--interactive') | Should Be $true
        ($args -contains '--silent') | Should Be $false
        (QaFila\Invoke-FilaPreparacao @($items[0]) $wg INTERATIVO $true).Ferramentas[0].Status | Should Be 'VERIFICADO'
    }
    It 'FILA-004 fila aguarda verificacao antes da proxima instalacao' {
        & (Get-Module QaFila) { $script:trace=@() }
        Mock Invoke-PacoteFila { param($CaminhoWinGet,$Argumentos) $script:trace+=('instala '+$Argumentos[2]); [PSCustomObject]@{Codigo=0;Erro=''} } -ModuleName QaFila
        Mock Get-VerificacaoFila { param($Item,$WinGet) $script:trace+=('verifica '+$Item.winget_id); $true } -ModuleName QaFila
        (QaFila\Invoke-FilaPreparacao @($items[1],$items[0]) $wg AUTOMATICO $true).Codigo | Should Be 0
        (& (Get-Module QaFila) { $script:trace -join ';' }) | Should Be 'instala Git.Git;verifica Git.Git;instala Microsoft.VisualStudioCode;verifica Microsoft.VisualStudioCode'
    }
    It 'FILA-005 cancelamento interrompe sem instalar' {
        Mock Confirm-AcaoFila {$false} -ModuleName QaFila
        $r=QaFila\Invoke-FilaPreparacao $items $wg AUTOMATICO $true
        $r.Ferramentas[0].Status | Should Be 'CANCELADO'
        $r.Ferramentas[1].Status | Should Be 'NAO_EXECUTADO'
        Assert-MockCalled Invoke-PacoteFila -ModuleName QaFila -Times 0 -Exactly -Scope It
    }
    It 'FILA-006 falha de download permissao ou cancelamento nativo interrompe fila' {
        Mock Invoke-PacoteFila { [PSCustomObject]@{Codigo=5;Erro='Fixture permissao/download'} } -ModuleName QaFila
        $r=QaFila\Invoke-FilaPreparacao $items $wg AUTOMATICO $true
        $r.Codigo | Should Be 1
        $r.Ferramentas[0].Status | Should Be 'FALHA'
        $r.Ferramentas[1].Status | Should Be 'NAO_EXECUTADO'
    }
    It 'FILA-007 reinicio necessario interrompe sem reiniciar' {
        Mock Invoke-PacoteFila { [PSCustomObject]@{Codigo=3010;Erro=''} } -ModuleName QaFila
        $r=QaFila\Invoke-FilaPreparacao $items $wg AUTOMATICO $true
        $r.Ferramentas[0].Status | Should Be 'REINICIO_NECESSARIO'
        $r.Codigo | Should Be 2
        Assert-MockCalled Invoke-PacoteFila -ModuleName QaFila -Times 1 -Exactly -Scope It
    }
    It 'FILA-008 programa sem funcionar impede proximo item' {
        Mock Get-VerificacaoFila {$false} -ModuleName QaFila
        $r=QaFila\Invoke-FilaPreparacao $items $wg AUTOMATICO $true
        $r.Ferramentas[0].Status | Should Be 'VERIFICACAO_PENDENTE'
        $r.Ferramentas[1].Status | Should Be 'NAO_EXECUTADO'
    }
    It 'FILA-009 retomada reconsulta instalado e nao reinstala nem atualiza' {
        Mock Get-PlanoFilaAtual {
            param($Item,$WinGet)
            [PSCustomObject]@{Item=$Item;Estado=[PSCustomObject]@{Instalacao='CONFIRMADA'};Plano=[PSCustomObject]@{Acao='ATUALIZAR'}}
        } -ModuleName QaFila
        $r=QaFila\Invoke-FilaPreparacao $items $wg AUTOMATICO $true
        @($r.Ferramentas | Where-Object Status -eq 'JA_VERIFICADO').Count | Should Be 2
        Assert-MockCalled Invoke-PacoteFila -ModuleName QaFila -Times 0 -Exactly -Scope It
        Assert-MockCalled Get-VerificacaoFila -ModuleName QaFila -Times 2 -Exactly -Scope It
    }
    It 'FILA-010 ausencia inconclusiva bloqueia antes da confirmacao' {
        Mock Get-PlanoFilaAtual {
            param($Item,$WinGet)
            [PSCustomObject]@{Item=$Item;Estado=[PSCustomObject]@{Instalacao='INCONCLUSIVA'};Deteccao=[PSCustomObject]@{Status='INCONCLUSIVA'};Plano=[PSCustomObject]@{Acao='REVISAR'}}
        } -ModuleName QaFila
        (QaFila\Invoke-FilaPreparacao $items $wg AUTOMATICO $true).Ferramentas[0].Status | Should Be 'REVISAR'
        Assert-MockCalled Confirm-AcaoFila -ModuleName QaFila -Times 0 -Exactly -Scope It
    }
    It 'FILA-011 servidor dependencias e ID adulterado sao bloqueados' {
        foreach ($i in @($catalog.ferramentas | Where-Object {$_.tipo -eq 'servico' -or -not $_.winget_id})) { (QaFila\Get-PoliticaFila $i) | Should Be $false }
        $fake=[PSCustomObject]@{nome='Fixture';tipo='cli';metodo_instalacao='winget';winget_id='Malicioso.ID';fila=@{habilitada=$true}}
        { QaFila\Get-ArgumentosFila $fake AUTOMATICO '1.0' } | Should Throw
    }
    It 'FILA-012 metadados indisponiveis nao aceitam termos nem instalam' {
        Mock Invoke-MetadadosFila { [PSCustomObject]@{Codigo=1;Versao='';Texto=''} } -ModuleName QaFila
        (QaFila\Invoke-FilaPreparacao $items $wg AUTOMATICO $true).Ferramentas[0].Status | Should Be 'INTERROMPIDO'
        Assert-MockCalled Confirm-AcaoFila -ModuleName QaFila -Times 0 -Exactly -Scope It
    }
    It 'FILA-013 mudanca depois de autorizar bloqueia mutacao' {
        & (Get-Module QaFila) { $script:queries=0 }
        Mock Invoke-MetadadosFila { $script:queries++; [PSCustomObject]@{Codigo=0;Versao='1.2.3';Texto=[string]$script:queries} } -ModuleName QaFila
        (QaFila\Invoke-FilaPreparacao $items $wg AUTOMATICO $true).Ferramentas[0].Status | Should Be 'INTERROMPIDO'
        Assert-MockCalled Invoke-PacoteFila -ModuleName QaFila -Times 0 -Exactly -Scope It
    }
    It 'FILA-014 barreiras rejeitam chamadas nativas e confirmacao sem mock' {
        Import-QAFunctions (Join-Path $repo 'scripts\fila.ps1') 'QaFilaBarreira'
        { QaFilaBarreira\Invoke-PacoteFila 'fixture' @() } | Should Throw 'BARREIRA_QA'
        { QaFilaBarreira\Confirm-AcaoFila 'fixture' } | Should Throw 'BARREIRA_QA'
        { QaFilaBarreira\Invoke-VersaoFila 'git.exe' } | Should Throw 'BARREIRA_QA'
    }
    It 'FILA-019 entrada principal integra fila com fontes instrumentadas no worker' {
        $worker=Join-Path $PSScriptRoot 'Invoke-SafeScenario.ps1'
        foreach($case in @(@('fila-sim',0,0),@('fila-apply',2,2),@('fila-cancel',0,1))) {
            $r=Invoke-QAScenario $worker $case[0]
            $r.Codigo | Should Be 0
            $r.Texto | Should Match "QA_CONTADORES: instalar=$($case[1]); confirmar=$($case[2])"
        }
    }
    It 'FILA-020 WinGet indisponivel bloqueia antes de qualquer mutacao' {
        (QaFila\Invoke-FilaPreparacao $items @{Disponivel=$false} AUTOMATICO $true).Ferramentas[0].Status | Should Be 'REVISAR'
        Assert-MockCalled Invoke-PacoteFila -ModuleName QaFila -Times 0 -Exactly -Scope It
    }
    It 'FILA-021 codigos WinGet de reinicio interrompem e preservam restantes' {
        Mock Invoke-PacoteFila { [PSCustomObject]@{Codigo=-1978334967;Erro=''} } -ModuleName QaFila
        $r=QaFila\Invoke-FilaPreparacao $items $wg AUTOMATICO $true
        $r.Ferramentas[0].Status | Should Be 'REINICIO_NECESSARIO'
        $r.Ferramentas[1].Status | Should Be 'NAO_EXECUTADO'
    }
    It 'FILA-025 conclusao nao herda codigo nativo de consulta anterior no menu' {
        $worker=Join-Path $PSScriptRoot 'Invoke-SafeScenario.ps1'
        foreach($case in @('single','fila-sim','fila-cancel')) {
            $r=Invoke-QAScenario $worker $case
            $r.Codigo | Should Be 0
            $r.Texto | Should Match 'QA_ULTIMO_CODIGO: 0'
        }
    }
    It 'FILA-027 falha no plano completo relata todos sem confirmar nem instalar' {
        Mock Get-PlanoFilaAtual { throw 'Falha ficticia de consulta' } -ModuleName QaFila
        $r=QaFila\Invoke-FilaPreparacao $items $wg AUTOMATICO $true
        $r.Codigo | Should Be 2
        $r.Ferramentas.Count | Should Be 2
        $r.Ferramentas[0].Status | Should Be 'INTERROMPIDO'
        $r.Ferramentas[0].Detalhe | Should Match 'Falha ficticia'
        $r.Ferramentas[1].Status | Should Be 'NAO_EXECUTADO'
        Assert-MockCalled Confirm-AcaoFila -ModuleName QaFila -Times 0 -Exactly -Scope It
        Assert-MockCalled Invoke-PacoteFila -ModuleName QaFila -Times 0 -Exactly -Scope It
    }
    It 'FILA-028 erro no segundo plano impede aplicar inclusive o primeiro' {
        Mock Get-PlanoFilaAtual {
            param($Item,$WinGet)
            if ($Item.nome -eq 'VS Code') { throw 'Falha ficticia no segundo item' }
            [PSCustomObject]@{Item=$Item;Estado=@{Instalacao='NAO LOCALIZADA'};Deteccao=@{Status='NAO LOCALIZADA'};Plano=@{Acao='INSTALAR'}}
        } -ModuleName QaFila
        $r=QaFila\Invoke-FilaPreparacao $items $wg AUTOMATICO $true
        $r.Codigo | Should Be 2
        $r.Ferramentas[0].Status | Should Be 'NAO_EXECUTADO'
        $r.Ferramentas[1].Status | Should Be 'INTERROMPIDO'
        Assert-MockCalled Confirm-AcaoFila -ModuleName QaFila -Times 0 -Exactly -Scope It
        Assert-MockCalled Invoke-PacoteFila -ModuleName QaFila -Times 0 -Exactly -Scope It
    }
    It 'FILA-026 metadados reconhecem Version e Versao acentuada no PowerShell 5.1' {
        $portuguese='Vers' + [char]0x00e3 + 'o: 21.0.4'
        (QaFila\Read-MetadadosFila @($portuguese,'License: fixture') 0).Versao | Should Be '21.0.4'
        (QaFila\Read-MetadadosFila @('Version: 1.2.3') 0).Versao | Should Be '1.2.3'
        (QaFila\Read-MetadadosFila @('Formato desconhecido') 1).Versao | Should Be ''
    }
}

Import-QAFunctions (Join-Path $repo 'scripts\fila.ps1') 'QaFilaVerificacao'
Describe 'Verificacao pos instalacao isolada' {
    BeforeEach {
        Mock Get-PlanoFilaAtual { [PSCustomObject]@{Estado=@{Instalacao='CONFIRMADA'};Deteccao=@{Status='CONFIRMADA'}} } -ModuleName QaFilaVerificacao
        Mock Invoke-VersaoFila { [PSCustomObject]@{Valida=$true;Versao='fixture 1.2.3'} } -ModuleName QaFilaVerificacao
    }
    It 'FILA-015 comando com versao valida confirma CLI' {
        (QaFilaVerificacao\Get-VerificacaoFila $items[0] $wg) | Should Be $true
    }
    It 'FILA-016 versao com falha nao confirma CLI' {
        Mock Invoke-VersaoFila { [PSCustomObject]@{Valida=$false;Versao=''} } -ModuleName QaFilaVerificacao
        (QaFilaVerificacao\Get-VerificacaoFila $items[0] $wg) | Should Be $false
    }
    It 'FILA-017 GUI sem verificacao funcional fica pendente' {
        $gui=$catalog.ferramentas | Where-Object nome -eq 'Postman'
        (QaFilaVerificacao\Get-VerificacaoFila $gui $wg) | Should Be $false
    }
    It 'FILA-018 JDK de outra linha nao confirma requisito 21' {
        $jdk=$catalog.ferramentas | Where-Object nome -eq 'Java JDK LTS'
        (QaFilaVerificacao\Get-VerificacaoFila $jdk $wg) | Should Be $false
        Mock Invoke-VersaoFila { [PSCustomObject]@{Valida=$true;Versao='javac 21.0.4'} } -ModuleName QaFilaVerificacao
        (QaFilaVerificacao\Get-VerificacaoFila $jdk $wg) | Should Be $true
    }
    It 'FILA-030 fila rejeita saida de erro com versao e retorno zero' {
        $r=QaFilaVerificacao\Read-VersaoFila @('Error: EPERM: fixture','Node.js v26.13.1') 0 'code.cmd'
        $r.Valida | Should Be $false
        $r.Versao | Should Be ''
        $r.Comando | Should Be 'code.cmd'
        (QaFilaVerificacao\Read-VersaoFila @('git version 2.56.0') 0 'git.exe').Valida | Should Be $true
        (QaFilaVerificacao\Read-VersaoFila @('git version 2.56.0') 1 'git.exe').Valida | Should Be $false
    }
}

Import-QAFunctions (Join-Path $repo 'scripts\verificar.ps1') 'QaVersoes'
Describe 'Diagnostico com versoes opcionais' {
    BeforeEach {
        Mock Get-Command { [PSCustomObject]@{Source='fixture/executavel'} } -ModuleName QaVersoes
        Mock Invoke-VersaoDiagnostico { [PSCustomObject]@{Valida=$true;Versao='fixture 1.2.3'} } -ModuleName QaVersoes
    }
    It 'FILA-022 diagnostico padrao nao executa versoes' {
        & (Get-Module QaVersoes) { $script:Versoes=$false }
        $r=@(QaVersoes\Get-FerramentasTerminal)
        @($r | Where-Object Versao -ne '-').Count | Should Be 0
        Assert-MockCalled Invoke-VersaoDiagnostico -ModuleName QaVersoes -Scope It -Times 0 -Exactly
    }
    It 'FILA-023 versoes opcionais distinguem resposta de funcionalidade completa' {
        & (Get-Module QaVersoes) { $script:Versoes=$true }
        $r=@(QaVersoes\Get-FerramentasTerminal)
        ($r | Where-Object Nome -eq 'Git').Versao | Should Be 'fixture 1.2.3'
        ($r | Where-Object Nome -eq 'Git').Observacao | Should Match 'nao valida todos'
        Assert-MockCalled Invoke-VersaoDiagnostico -ModuleName QaVersoes -Scope It -Times 9 -Exactly
    }
    It 'FILA-024 falha de versao mantem presenca sem afirmar funcionamento' {
        & (Get-Module QaVersoes) { $script:Versoes=$true }
        Mock Invoke-VersaoDiagnostico { [PSCustomObject]@{Valida=$false;Versao='-'} } -ModuleName QaVersoes
        $r=@(QaVersoes\Get-FerramentasTerminal)
        ($r | Where-Object Nome -eq 'Git').Status | Should Be 'ENCONTRADO'
        ($r | Where-Object Nome -eq 'Git').Observacao | Should Match 'inconclusivos'
    }
    It 'FILA-029 mensagem de erro com numeros e codigo zero nao comprova versao' {
        $r=QaVersoes\Read-VersaoDiagnostico @('Error: EPERM: fixture','Node.js v26.13.1') 0
        $r.Valida | Should Be $false
        $r.Versao | Should Be '-'
        $ok=QaVersoes\Read-VersaoDiagnostico @('1.146.0','fixture-commit','x64') 0
        $ok.Valida | Should Be $true
        $ok.Versao | Should Match '^1.146.0'
        (QaVersoes\Read-VersaoDiagnostico @('git version 2.56.0') 1).Valida | Should Be $false
    }
}
