#requires -Version 5.1
$repo=Split-Path -Parent $PSScriptRoot
. (Join-Path $PSScriptRoot 'TestSupport.ps1')
Import-QAFunctions (Join-Path $repo 'scripts/canivete.ps1') 'QaMenu'

Describe 'Menu com scripts substituidos por barreiras' {
    BeforeEach {
        & (Get-Module QaMenu) { $script:answers=New-Object 'Collections.Generic.Queue[string]'; $script:calls=@() }
        Mock Write-Host {} -ModuleName QaMenu
        Mock Read-Host { $script:answers.Dequeue() } -ModuleName QaMenu
        Mock Invoke-ScriptMenu {
            param($Script,$Opcoes)
            $script:calls += [PSCustomObject]@{Script=$Script;Opcoes=$Opcoes.Clone()}
            $global:LASTEXITCODE=0
        } -ModuleName QaMenu
    }
    It 'MEN-001 selecao CSV e modo sao preservados entre simulacao e aplicacao falsa' {
        & (Get-Module QaMenu) { foreach($a in @('2','','INTERATIVO','Git, VS Code','PREPARAR')) { $script:answers.Enqueue($a) } }
        QaMenu\Invoke-MenuCanivete
        $calls=& (Get-Module QaMenu) { $script:calls }
        $calls.Count | Should Be 2
        $calls[0].Script | Should Be 'instalar.ps1'
        $calls[0].Opcoes.ContainsKey('Aplicar') | Should Be $false
        $calls[0].Opcoes.Ferramentas[0] | Should Be 'Git, VS Code'
        $calls[1].Opcoes.Ferramentas[0] | Should Be 'Git, VS Code'
        $calls[1].Opcoes.Modo | Should Be 'INTERATIVO'
        $calls[1].Opcoes.Aplicar | Should Be $true
        (& (Get-Module QaMenu) { $script:answers.Count }) | Should Be 0
    }
    It 'MEN-002 perfil simula por padrao e recusa nao solicita aplicacao' {
        & (Get-Module QaMenu) { foreach($a in @('2','essencial','','')) { $script:answers.Enqueue($a) } }
        QaMenu\Invoke-MenuCanivete
        $calls=@(& (Get-Module QaMenu) { $script:calls })
        $calls.Count | Should Be 1
        $calls[0].Opcoes.Perfil | Should Be 'essencial'
        $calls[0].Opcoes.Modo | Should Be 'AUTOMATICO'
        $calls[0].Opcoes.ContainsKey('Aplicar') | Should Be $false
    }
    It 'MEN-003 selecao vazia cancela antes de chamar instalador' {
        & (Get-Module QaMenu) { foreach($a in @('2','','','')) { $script:answers.Enqueue($a) } }
        QaMenu\Invoke-MenuCanivete
        Assert-MockCalled Invoke-ScriptMenu -ModuleName QaMenu -Scope It -Times 0 -Exactly
    }
    It 'MEN-004 catalogo completo exige selecao T e confirmacao exata' {
        & (Get-Module QaMenu) { foreach($a in @('2','','','T','preparar')) { $script:answers.Enqueue($a) } }
        QaMenu\Invoke-MenuCanivete
        $calls=@(& (Get-Module QaMenu) { $script:calls })
        $calls.Count | Should Be 1
        $calls[0].Opcoes.Todas | Should Be $true
        $calls[0].Opcoes.ContainsKey('Aplicar') | Should Be $false
    }
    It 'MEN-005 simulacao com erro nao oferece aplicacao' {
        Mock Invoke-ScriptMenu { $global:LASTEXITCODE=2 } -ModuleName QaMenu
        & (Get-Module QaMenu) { foreach($a in @('2','essencial','')) { $script:answers.Enqueue($a) } }
        QaMenu\Invoke-MenuCanivete
        Assert-MockCalled Invoke-ScriptMenu -ModuleName QaMenu -Scope It -Times 1 -Exactly
        $global:LASTEXITCODE | Should Be 2
        (& (Get-Module QaMenu) { $script:answers.Count }) | Should Be 0
    }
    It 'MEN-006 criacao conserva destino final e omite npm por padrao' {
        & (Get-Module QaMenu) { foreach($a in @('3','estudo','fixture/raiz-final','','','PREPARAR')) { $script:answers.Enqueue($a) } }
        QaMenu\Invoke-MenuCanivete
        $calls=& (Get-Module QaMenu) { $script:calls }
        $calls.Count | Should Be 2
        $calls[0].Opcoes.ContainsKey('Aplicar') | Should Be $false
        $calls[1].Script | Should Be 'criar-projeto.ps1'
        $calls[1].Opcoes.Destino | Should Be 'fixture/raiz-final'
        $calls[1].Opcoes.Nome | Should Be 'estudo'
        $calls[1].Opcoes.SomenteEstrutura | Should Be $true
        $calls[1].Opcoes.Aplicar | Should Be $true
    }
    It 'MEN-007 diagnostico encaminha projeto sem solicitar alteracoes' {
        & (Get-Module QaMenu) { foreach($a in @('1','fixture/projeto')) { $script:answers.Enqueue($a) } }
        QaMenu\Invoke-MenuCanivete
        $calls=@(& (Get-Module QaMenu) { $script:calls })
        $calls.Count | Should Be 1
        $calls[0].Script | Should Be 'verificar.ps1'
        $calls[0].Opcoes.Projeto | Should Be 'fixture/projeto'
        $calls[0].Opcoes.ContainsKey('Aplicar') | Should Be $false
    }
    It 'MEN-008 modo invalido bloqueia antes de chamar scripts' {
        & (Get-Module QaMenu) { foreach($a in @('2','essencial','invalido')) { $script:answers.Enqueue($a) } }
        { QaMenu\Invoke-MenuCanivete } | Should Throw 'Modo invalido'
        Assert-MockCalled Invoke-ScriptMenu -ModuleName QaMenu -Scope It -Times 0 -Exactly
    }
    It 'MEN-009 barreira impede execucao de scripts reais sem mock' {
        Import-QAFunctions (Join-Path $repo 'scripts/canivete.ps1') 'QaMenuBarreira'
        { QaMenuBarreira\Invoke-ScriptMenu 'instalar.ps1' @{Aplicar=$true} } | Should Throw 'BARREIRA_QA'
    }
}
