#requires -Version 5.1
[CmdletBinding()]
param()
function Invoke-ScriptMenu {
    param([ValidateSet('verificar.ps1','instalar.ps1','criar-projeto.ps1')][string]$Script, [hashtable]$Opcoes)
    # Unico ponto de chamada dos scripts; substituido por barreira no QA.
    $global:LASTEXITCODE=0
    & (Join-Path $PSScriptRoot $Script) @Opcoes
}

function Invoke-MenuCanivete {
    Write-Host 'Canivete Suico - NETO-LAB'
    Write-Host '1 Diagnosticar | 2 Preparar ambiente | 3 Criar projeto | outra tecla Sair'
    $choice=Read-Host 'Opcao'
    $global:LASTEXITCODE=0
    switch ($choice) {
        '1' {
            $project=Read-Host 'Pasta do projeto para leitura (Enter para somente ambiente)'
            Invoke-ScriptMenu 'verificar.ps1' @{Projeto=$project;Versoes=$true}
        }
        '2' {
            Write-Host 'Perfis: essencial, apis-bancos, avancado. Enter permite selecionar ferramentas por nome.'
            $profile=Read-Host 'Perfil'
            $mode=Read-Host 'Modo AUTOMATICO (Enter) ou INTERATIVO'
            if (-not $mode) { $mode='AUTOMATICO' }
            if ($mode -notin @('AUTOMATICO','INTERATIVO')) { throw 'Modo invalido.' }
            $options=@{Fila=$true;Modo=$mode}
            if ($profile) { $options.Perfil=$profile }
            else {
                $catalog=Get-Content -LiteralPath (Join-Path (Split-Path -Parent $PSScriptRoot) 'config/ferramentas.json') -Raw -Encoding UTF8 | ConvertFrom-Json
                Write-Host ('Ferramentas: ' + (($catalog.ferramentas | ForEach-Object { $_.nome }) -join ', '))
                $selection=Read-Host 'Nomes separados por virgula (ex.: Git, VS Code), T para todas ou Enter para cancelar'
                if ([string]::IsNullOrWhiteSpace($selection) -or $selection.Trim() -eq 'Q') { return }
                if ($selection.Trim() -eq 'T') { $options.Todas=$true }
                else { $options.Ferramentas=@($selection) }
            }
            Invoke-ScriptMenu 'instalar.ps1' $options
            if ($LASTEXITCODE) { return }
            if ((Read-Host 'Digite PREPARAR para solicitar aplicacao; Enter encerra a simulacao') -ceq 'PREPARAR') {
                $options.Aplicar=$true
                Invoke-ScriptMenu 'instalar.ps1' $options
            }
        }
        '3' {
            $name=Read-Host 'Identificacao (minusculas, numeros e hifens)'
            $destination=Read-Host 'Pasta final do projeto'
            $type=Read-Host 'Tipo pasta ou playwright-typescript (Enter)'
            if (-not $type) { $type='playwright-typescript' }
            if ($type -notin @('pasta','playwright-typescript')) { throw 'Tipo invalido.' }
            $structure=(Read-Host 'Somente estrutura, sem solicitar npm? S (Enter) ou N') -ne 'N'
            $options=@{Tipo=$type;Nome=$name;Destino=$destination;SomenteEstrutura=$structure}
            Invoke-ScriptMenu 'criar-projeto.ps1' $options
            if ($LASTEXITCODE) { return }
            if ((Read-Host 'Digite PREPARAR para solicitar criacao; Enter encerra a simulacao') -ceq 'PREPARAR') {
                $options.Aplicar=$true
                Invoke-ScriptMenu 'criar-projeto.ps1' $options
            }
        }
    }
}

if (-not [Environment]::UserInteractive -or [Console]::IsInputRedirected) { throw 'Abra um terminal interativo para utilizar o menu.' }
Invoke-MenuCanivete
