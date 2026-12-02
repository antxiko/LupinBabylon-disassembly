# lanza_psg.ps1 -nombre psg_04 -siempre 4 [-segs 90]: UN openMSX (Sony HB-F900, MSX2 japones a 60 Hz), sin
# ventana, con tools/omsx_psg.tcl: lo que el juego escribe de verdad en el PSG, en work/<nombre>/psg.txt. La
# primera peticion (la del logotipo, p02:8E6F con B = 0) se cambia por -siempre y las demas se desvian a un
# `ret` del motor (p03:A029).
param([string]$nombre = "psg", [string]$segs = "90", [string]$siempre = "", [string]$maquina = "Sony_HB-F900")
$raiz = Split-Path -Parent $PSScriptRoot
Set-Location $raiz
New-Item -ItemType Directory -Force "work/$nombre" | Out-Null
$env:PSG_OUT = "work/$nombre"
$env:PSG_FIN = $segs
$env:PSG_SIEMPRE = $siempre
# el motor en el banco 3 (en 0xA000 durante la interrupcion): el cuadro A009 (`jp A0B5h`, C3h = 195) y la
# peticion A006 (`jp A02Ah`, C3h = 195)
$env:PSG_FRAME = "0xA009"
$env:PSG_FRAME_BYTE = "195"
$env:PSG_PIDE = "0xA006"
$env:PSG_PIDE_BYTE = "195"
# la RAM del motor: F100-F21F (61696, 288 bytes)
$env:PSG_MRAM = "61696 288"
$env:PSG_PIDE_NO = ""
$env:PSG_TECLAS = "0:0x00"
# las peticiones de despues de la primera se desvian al `ret` de p03:A029
$env:PSG_SOLO = "0xA029"
# y las llamadas a callar (p03:A017, `xor a`, AFh = 175) tambien
$env:PSG_INIT = "0xA017 175"
$args_ = @("-machine", $maquina, "-cart", "babylon.rom", "-romtype", "ASCII8", "-script", "tools/omsx_psg.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -Wait -WindowStyle Minimized
"hecho" | Out-File -Encoding ascii "work/$nombre/fin.txt"
