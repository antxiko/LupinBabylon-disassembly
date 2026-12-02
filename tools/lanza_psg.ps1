# lanza_psg.ps1 -nombre psg_04 -siempre 4 [-segs 90]: UN openMSX (Sony HB-F900, MSX2 japones a 60 Hz), sin
# ventana, con tools/omsx_psg.tcl: lo que el juego escribe de verdad en el PSG, en work/<nombre>/psg.txt. La
# primera peticion (la 1 que pide el titulo en p00:5E3F) se cambia por -siempre y las demas se desvian a un `ret`
# del motor (p02:9D3F).
param([string]$nombre = "psg", [string]$segs = "90", [string]$siempre = "", [string]$maquina = "Sony_HB-F900")
$raiz = Split-Path -Parent $PSScriptRoot
Set-Location $raiz
New-Item -ItemType Directory -Force "work/$nombre" | Out-Null
$env:PSG_OUT = "work/$nombre"
$env:PSG_FIN = $segs
$env:PSG_SIEMPRE = $siempre
# el motor en el banco 2 (siempre puesto): el cuadro p02:9C13 (`ld a,(F20Ch)`, 3Ah = 58) y la peticion p02:9B87
# (`push af`, F5h = 245)
$env:PSG_FRAME = "0x9C13"
$env:PSG_FRAME_BYTE = "58"
$env:PSG_PIDE = "0x9B87"
$env:PSG_PIDE_BYTE = "245"
# la RAM del motor: F200-F31F (61952, 288 bytes)
$env:PSG_MRAM = "61952 288"
$env:PSG_PIDE_NO = ""
$env:PSG_TECLAS = "0:0x00"
$env:PSG_SOLO = "0x9D3F"
# a los 50 s el titulo vuelve a empezar y llama a p02:9B71 (`xor a`, AFh = 175), que calla todo: tras la primera
# peticion esa llamada tambien se desvia
$env:PSG_INIT = "0x9B71 175"
$args_ = @("-machine", $maquina, "-cart", "babylon.rom", "-romtype", "ASCII8", "-script", "tools/omsx_psg.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -Wait -WindowStyle Minimized
"hecho" | Out-File -Encoding ascii "work/$nombre/fin.txt"
