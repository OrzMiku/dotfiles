Set-PSReadLineOption -EditMode Emacs
Set-PSReadLineKeyHandler -Key "Ctrl+LeftArrow" -Function BackwardWord
Set-PSReadLineKeyHandler -Key "Ctrl+RightArrow" -Function ForwardWord
Set-PSReadLineKeyHandler -Key "Ctrl+Backspace" -Function BackwardKillWord
Set-PSReadLineKeyHandler -Key "Ctrl+w" -Function BackwardKillWord

# fzf
Import-Module PSFzf -ErrorAction SilentlyContinue
if (Get-Module PSFzf) {
  Set-PSFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r'
}

# starship
if(Get-Command starship -CommandType Application -ErrorAction SilentlyContinue) {
  Invoke-Expression (&starship init powershell)
}

# fnm
if(Get-Command fnm -CommandType Application -ErrorAction SilentlyContinue) {
  fnm env --use-on-cd --shell powershell | Out-String | Invoke-Expression
}

# nvim
$env:EDITOR = "nvim"
