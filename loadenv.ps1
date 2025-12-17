
if ($args.Count -gt 0) {
    $myPath = $args[0]
} else {
    $myPath = ".env"
}

[string[]]$variables = Get-Content -Path $myPath -Encoding utf8

"
Set environment variables:"

foreach($var in $variables) {

    $var = $var.Trim()

    if ($var.Length -eq 0) {
        continue
    }
    if ($var[0] -eq '#') {
        continue
    }
    
    $keyVal = $var -split '=', 2
    $key = $keyVal[0].Trim()
    $val = $keyVal[1].Trim()

    if ($val -match '"([^"]*)"') {
        $val = $matches[1]
    } else {
        $val = ($val -replace '#.*$', '').Trim()
    }

    "    $key = $val"

    [Environment]::SetEnvironmentVariable($key, $val)
}

"
I hope it worked 💔
"
