@Echo OFF

For /F "Usebackq Delims=" %%# in (
    "PingComputers.txt"
) do (
    Echo+
    Echo [*] Pinging: %%#

    Ping -n 2 "%%#" 2>nul && (
        Echo     [OK]) || (
        Echo     [FAILED])
)

Pause&Exit