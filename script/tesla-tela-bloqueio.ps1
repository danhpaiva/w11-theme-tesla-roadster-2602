# Caminho da imagem para a tela de bloqueio
$ImagePath = "C:\Users\daniel\Desktop\DesktopBackground\tesla-roadster-flying-car-demonstration-wallpaper.jpg"

if (-not (Test-Path -Path $ImagePath)) {
    Write-Error "Arquivo nao encontrado em: $ImagePath"
    exit 1
}

try {
    # Carrega os tipos WinRT necessários
    [void][Windows.System.UserProfile.LockScreen, Windows.System.UserProfile, ContentType = WindowsRuntime]
    [void][Windows.Storage.StorageFile, Windows.Storage.StorageFile, ContentType = WindowsRuntime]

    # Helper para aguardar operações assíncronas (IAsyncAction / IAsyncOperation) no PowerShell
    Add-Type -AssemblyName System.Runtime.WindowsRuntime
    $AsTaskGeneric = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
        $_.Name -eq 'AsTask' -and
        $_.GetParameters().Count -eq 1 -and
        $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1'
    })[0]

    function Await($WinRtTask, $ResultType) {
        $AsTask = $AsTaskGeneric.MakeGenericMethod($ResultType)
        $NetTask = $AsTask.Invoke($null, @($WinRtTask))
        $NetTask.Wait(-1) | Out-Null
        $NetTask.Result
    }

    $AsTaskAction = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
        $_.Name -eq 'AsTask' -and
        $_.GetParameters().Count -eq 1 -and
        $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncAction'
    })[0]

    function AwaitAction($WinRtAction) {
        $NetTask = $AsTaskAction.Invoke($null, @($WinRtAction))
        $NetTask.Wait(-1) | Out-Null
    }

    # Obtém o StorageFile e aplica na tela de bloqueio
    $FullPath = (Resolve-Path -Path $ImagePath).Path
    $StorageFile = Await ([Windows.Storage.StorageFile]::GetFileFromPathAsync($FullPath)) ([Windows.Storage.StorageFile])
    AwaitAction ([Windows.System.UserProfile.LockScreen]::SetImageFileAsync($StorageFile))

    Write-Host "Tela de bloqueio atualizada com sucesso!" -ForegroundColor Green
}
catch {
    Write-Error "Falha ao definir a tela de bloqueio: $_"
    exit 1
}