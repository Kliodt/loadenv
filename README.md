# loadenv

Simple **Powershell** script that sets environment variables from the `.env` file in the current terminal

Simple usage:
```
C:\abcdef> .\loadenv.ps1
```

Custom `.env` file path may be specified as an argument (by default, searches for .env in current directory)

```
C:\abcdef> .\loadenv.ps1 .dev.env
```

Script can be called like that when placed to the location that is in the `PATH`:
```
C:\abcdef> loadenv
```

Output for the example [.env](.env) file:

```
C:\abcdef> .\loadenv.ps1

Set environment variables:
    HELLO = world
    HELLO_WO = hello wo
    SPACES = fooooo
    NO_SPACES = boooooo
    ABCD = poo
    ABCDE = bar bar var
    ABCDEF = bar #non-comment foo

I hope it worked 💔
```
Let's test it:
```
C:\abcdef> echo $env:HELLO
world
```