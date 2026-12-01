#requires -Version 5.1
[CmdletBinding()]
param()
if (-not [Environment]::UserInteractive -or [Console]::IsInputRedirected) { throw 'Abra um terminal interativo para utilizar o menu.' }
Write-Host 'Canivete Suico - NETO-LAB'
Write-Host '1 Diagnosticar | 2 Preparar ambiente | 3 Criar projeto | outra tecla Sair'
$choice=Read-Host 'Opcao'
$global:LASTEXITCODE=0
switch ($choice) {
    '1' {
        $project=Read-Host 'Pasta do projeto para leitura (Enter para somente ambiente)'
        & (Join-Path $PSScriptRoot 'verificar.ps1') -Projeto $project -Versoes
    }
    '2' {
        Write-Host 'Perfis: essencial, apis-bancos, avancado. Enter abre selecao individual/multipla.'
        $profile=Read-Host 'Perfil'
        $mode=Read-Host 'Modo AUTOMATICO (Enter) ou INTERATIVO'
        if (-not $mode) { $mode='AUTOMATICO' }
        if ($mode -notin @('AUTOMATICO','INTERATIVO')) { throw 'Modo invalido.' }
        $options=@{Fila=$true;Modo=$mode}
        if ($profile) { $options.Perfil=$profile }
        & (Join-Path $PSScriptRoot 'instalar.ps1') @options
        if ($LASTEXITCODE) { return }
        if ((Read-Host 'Digite PREPARAR para solicitar aplicacao; Enter encerra a simulacao') -ceq 'PREPARAR') {
            $options.Aplicar=$true
            & (Join-Path $PSScriptRoot 'instalar.ps1') @options
        }
    }
    '3' {
        $name=Read-Host 'Identificacao (minusculas, numeros e hifens)'
        $destination=Read-Host 'Pasta final do projeto'
        $type=Read-Host 'Tipo pasta ou playwright-typescript (Enter)'
        if (-not $type) { $type='playwright-typescript' }
        if ($type -notin @('pasta','playwright-typescript')) { throw 'Tipo invalido.' }
        $structure=(Read-Host 'Somente estrutura, sem solicitar npm? S (Enter) ou N') -ne 'N'
        & (Join-Path $PSScriptRoot 'criar-projeto.ps1') -Tipo $type -Nome $name -Destino $destination -SomenteEstrutura:$structure
        if ($LASTEXITCODE) { return }
        if ((Read-Host 'Digite PREPARAR para solicitar criacao; Enter encerra a simulacao') -ceq 'PREPARAR') {
            & (Join-Path $PSScriptRoot 'criar-projeto.ps1') -Tipo $type -Nome $name -Destino $destination -SomenteEstrutura:$structure -Aplicar
        }
    }
}
