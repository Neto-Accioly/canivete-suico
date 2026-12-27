#requires -Version 5.1
# Funcoes da fila; carregadas por instalar.ps1 somente com -Fila.
function Get-PoliticaFila {
    param($Item)
    # Defesa adicional: o catalogo nao pode autorizar servidores ou IDs arbitrarios.
    $ids = @('Git.Git','Microsoft.VisualStudioCode','OpenJS.NodeJS.LTS',
        'EclipseAdoptium.Temurin.21.JDK','JetBrains.IntelliJIDEA.Community',
        'Postman.Postman','Insomnia.Insomnia','Oracle.MySQLWorkbench',
        'GrafanaLabs.k6','MongoDB.Compass.Full','MongoDB.Shell','GitHub.cli',
        'DBeaver.DBeaver.Community','SQLite.SQLite')
    return $Item.metodo_instalacao -eq 'winget' -and $Item.tipo -ne 'servico' -and
        $Item.winget_id -cin $ids -and $Item.nome -notmatch 'Docker' -and $Item.fila.habilitada -eq $true
}

function Get-PlanoFilaAtual {
    param($Item, $WinGet)
    if ($Item.nome -eq 'Node.js LTS') { return Get-PlanoNodeAtual $Item $WinGet }
    $consulta = Get-RegistrosInstalacao
    $estado = Get-EstadoWinGet $Item $WinGet
    $WinGet.Estado = $estado
    $deteccao = Get-Deteccao $Item $consulta $WinGet
    [PSCustomObject]@{Item=$Item;Estado=$estado;Deteccao=$deteccao;Plano=(Get-AcaoPlano $Item $deteccao $estado)}
}

function Get-OrdemFila {
    param([object[]]$Itens)
    # Ordem centralizada no JSON; prioridade editorial nao implica dependencia.
    return @($Itens | Sort-Object @{Expression={ if ($_.fila) { [int]$_.fila.ordem } else { 999 } }}, nome)
}

function Confirm-AcaoFila {
    param([string]$Frase)
    if (-not [Environment]::UserInteractive -or [Console]::IsInputRedirected) { throw 'Confirmacao exige terminal interativo, sem entrada redirecionada.' }
    return (Read-Host "Digite exatamente $Frase; outra resposta cancela a fila") -ceq $Frase
}

function Invoke-MetadadosFila {
    param([string]$CaminhoWinGet, [string]$Id)
    if ($Id -cnotmatch '^[A-Za-z0-9][A-Za-z0-9._-]*$') { throw 'ID invalido.' }
    $lines = @(& $CaminhoWinGet show --id $Id --exact --source winget --disable-interactivity 2>&1)
    $code = $LASTEXITCODE
    Read-MetadadosFila $lines $code
}

function Read-MetadadosFila {
    param([object[]]$Linhas, [int]$Codigo)
    $lines=$Linhas
    $text = ($lines | ForEach-Object { [string]$_ }) -join "`n"
    $version = ''
    foreach ($line in $lines) { if ([string]$line -match '^(?:Version|Vers[a\u00e3]o):\s*(\S+)\s*$') { $version=$Matches[1] } }
    [PSCustomObject]@{Codigo=$Codigo;Texto=$text;Versao=$version}
}

function Get-ArgumentosFila {
    param($Item, [ValidateSet('AUTOMATICO','INTERATIVO')][string]$Modo, [string]$Versao)
    if (-not (Get-PoliticaFila $Item)) { throw 'Pacote sem politica revisada; aplicar bloqueado.' }
    if ($Versao -cnotmatch '^[A-Za-z0-9][A-Za-z0-9.+_-]*$') { throw 'Versao exige revisao.' }
    $option = if ($Modo -eq 'AUTOMATICO') { '--silent' } else { '--interactive' }
    @('install','--id',$Item.winget_id,'--exact','--version',$Versao,'--source','winget',
        $option,'--no-upgrade','--skip-dependencies','--disable-interactivity','--accept-package-agreements')
}

function Invoke-PacoteFila {
    param([string]$CaminhoWinGet, [string[]]$Argumentos)
    # Unica barreira de mutacao da fila. Nunca chamar sem mocks durante QA.
    try {
        & $CaminhoWinGet @Argumentos | Out-Host
        [PSCustomObject]@{Codigo=$LASTEXITCODE;Erro=''}
    }
    catch { [PSCustomObject]@{Codigo=$null;Erro=$_.Exception.Message} }
}

function Read-VersaoFila {
    param([object[]]$Linhas, [int]$Codigo, [string]$Comando)
    $text=($Linhas -join "`n").Trim()
    $valid=$Codigo -eq 0 -and $text -match '\d+\.\d+' -and $text -notmatch '(?im)^\s*(?:error|erro|fatal|exception)\b'
    [PSCustomObject]@{Valida=$valid;Versao=$(if ($valid) { $text } else { '' });Codigo=$Codigo;Comando=$Comando}
}

function Invoke-VersaoFila {
    param([string]$Comando)
    $allowed = @('git.exe','node.exe','npm.cmd','java.exe','javac.exe','mvn.cmd','code.cmd','k6.exe','gh.exe','mongosh.exe','sqlite3.exe')
    if ($Comando -cnotin $allowed) { throw 'Comando de versao nao autorizado.' }
    $pathAntes=$env:PATH
    try {
        $env:PATH=Get-PathVerificacao
        $cmd=Get-Command $Comando -CommandType Application -ErrorAction Stop | Select-Object -First 1
        if (Test-WindowsApps $cmd.Source) { throw 'Alias nao validado.' }
        $file=Get-Item -LiteralPath $cmd.Source -ErrorAction Stop
        if (($file.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Link nao validado.' }
        $arg = if ($Comando -in @('java.exe','javac.exe','mvn.cmd')) { '-version' } elseif ($Comando -eq 'sqlite3.exe') { '-version' } else { '--version' }
        $lines=@(& $cmd.Source $arg 2>&1)
        $code=$LASTEXITCODE
        Read-VersaoFila $lines $code $Comando
    }
    catch { [PSCustomObject]@{Valida=$false;Versao='';Codigo=$null;Comando=$Comando} }
    finally { $env:PATH=$pathAntes }
}

function Get-VerificacaoFila {
    param($Item, $WinGet)
    if ($Item.nome -eq 'Node.js LTS') { return (Get-VerificacaoNode $WinGet.Caminho).Concluida }
    $p=Get-PlanoFilaAtual $Item $WinGet
    if ($p.Estado.Instalacao -ne 'CONFIRMADA' -or $p.Deteccao.Status -ne 'CONFIRMADA') { return $false }
    $commands=@($Item.fila.comandos)
    if (-not $commands.Count) {
        # GUI: inventario nao comprova abertura/funcionamento. Exige revisao manual.
        return $false
    }
    foreach ($command in $commands) {
        $v=Invoke-VersaoFila $command
        if (-not $v.Valida) { return $false }
        if ($Item.nome -eq 'Java JDK LTS' -and $v.Versao -notmatch '(?m)(?:version\s+"|javac\s+)21\.') { return $false }
    }
    return $true
}

function Invoke-FilaPreparacao {
    param([object[]]$Itens, $WinGet, [ValidateSet('AUTOMATICO','INTERATIVO')][string]$Modo='AUTOMATICO', [bool]$Autorizado=$false)
    $ordered=@(Get-OrdemFila $Itens)
    $records=@(); $plans=@()
    # Plano completo antes da primeira confirmacao ou mutacao.
    foreach ($item in $ordered) {
        try {
        $p=Get-PlanoFilaAtual $item $WinGet
        $plans += $p
        Write-Host "$($item.nome) | $($p.Plano.Acao) | instalada: $($p.Estado.Instalada) | disponivel: $($p.Estado.Disponivel) | $($item.metodo_instalacao) / winget | $($p.Plano.Motivo)"
        }
        catch {
            $reason=$_.Exception.Message
            $records=@(foreach ($selected in $ordered) {
                $failed=$selected.nome -ceq $item.nome
                [PSCustomObject]@{
                    Nome=$selected.nome;Id=$selected.winget_id
                    Status=$(if ($failed) { 'INTERROMPIDO' } else { 'NAO_EXECUTADO' })
                    Detalhe=$(if ($failed) { $reason } else { 'Plano completo indisponivel; nenhuma instalacao iniciada.' })
                }
            })
            return [PSCustomObject]@{Codigo=2;Ferramentas=$records;Modo=$Modo;Simulacao=(-not $Autorizado)}
        }
    }
    $stop=$false; $exitCode=0; $index=0
    foreach ($plan in $plans) {
        $index++; $item=$plan.Item; $status='SIMULACAO'; $detail=$plan.Plano.Acao
        if ($stop) { $status='NAO_EXECUTADO' }
        elseif (-not $Autorizado) { }
        else {
            try {
                $current=Get-PlanoFilaAtual $item $WinGet
                if (-not (Get-PoliticaFila $item)) { $status='REVISAR'; $detail='Metodo/servidor/pacote sem politica de aplicacao.'; $exitCode=2; $stop=$true }
                elseif ($current.Estado.Instalacao -eq 'CONFIRMADA') {
                    if (Get-VerificacaoFila $item $WinGet) { $status='JA_VERIFICADO'; $detail='Preservado; nenhuma atualizacao real.' }
                    else { $status='VERIFICACAO_PENDENTE'; $exitCode=2; $stop=$true }
                }
                elseif ($current.Plano.Acao -ne 'INSTALAR' -or $current.Deteccao.Status -ne 'NAO LOCALIZADA' -or
                    @($current.Deteccao.Evidencias | Where-Object Status -ne 'NAO LOCALIZADA').Count -or -not $WinGet.Disponivel) {
                    $status='REVISAR'; $detail='Ausencia nao comprovada ou WinGet indisponivel.'; $exitCode=2; $stop=$true
                }
                else {
                    $meta=Invoke-MetadadosFila $WinGet.Caminho $item.winget_id
                    if ($meta.Codigo -ne 0 -or -not $meta.Versao) { throw 'Pacote/versao/termos nao puderam ser consultados; nenhuma instalacao.' }
                    $arguments=@(Get-ArgumentosFila $item $Modo $meta.Versao)
                    Write-Host $meta.Texto
                    Write-Host "Ferramenta $index de $($plans.Count) - $($item.nome) | $Modo"
                    Write-Host "Comando: winget $($arguments -join ' ')"
                    Write-Host 'Leia os termos/licencas e URLs acima antes de autorizar seu aceite. UAC pode exigir participacao; nao sera contornado. Nenhum upgrade, dependencia adicional ou reinicio automatico.'
                    if (-not (Confirm-AcaoFila "INSTALAR E ACEITAR TERMOS $($item.winget_id) $($meta.Versao) $Modo")) { $status='CANCELADO'; $stop=$true }
                    else {
                        $last=Get-PlanoFilaAtual $item $WinGet
                        if ($last.Plano.Acao -ne 'INSTALAR' -or $last.Deteccao.Status -ne 'NAO LOCALIZADA' -or
                            @($last.Deteccao.Evidencias | Where-Object Status -ne 'NAO LOCALIZADA').Count) { throw 'Ambiente mudou apos confirmacao; gere novo plano.' }
                        $check=Invoke-MetadadosFila $WinGet.Caminho $item.winget_id
                        if ($check.Codigo -ne 0 -or $check.Texto -cne $meta.Texto -or $check.Versao -cne $meta.Versao) { throw 'Metadados/termos mudaram; nova revisao necessaria.' }
                        $run=Invoke-PacoteFila $WinGet.Caminho $arguments
                        $detail="Codigo instalador: $($run.Codigo)"
                        if ($run.Codigo -in @(3010,1641,-1978334967,-1978334966)) { $status='REINICIO_NECESSARIO'; $exitCode=2; $stop=$true }
                        elseif ($run.Erro -or $null -eq $run.Codigo -or $run.Codigo -ne 0) { $status='FALHA'; $exitCode=1; $stop=$true }
                        elseif (Get-VerificacaoFila $item $WinGet) { $status='VERIFICADO' }
                        else { $status='VERIFICACAO_PENDENTE'; $exitCode=2; $stop=$true }
                    }
                }
            }
            catch { $status='INTERROMPIDO'; $detail=$_.Exception.Message; $exitCode=2; $stop=$true }
        }
        $records += [PSCustomObject]@{Nome=$item.nome;Id=$item.winget_id;Status=$status;Detalhe=$detail}
    }
    [PSCustomObject]@{Codigo=$exitCode;Ferramentas=$records;Modo=$Modo;Simulacao=(-not $Autorizado)}
}
