{ ... }: {
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = false;
      cleanup = "zap";
      extraFlags = [ "-v" ];
    };
    taps = [
      {
        name = "chen08209/tap";
        trusted = true;
      }
      {
        name = "abue-ammar/tinycast";
        trusted = true;
      }
      {
        name = "d12frosted/emacs-plus";
        trusted = true;
      }
    ];
    casks = [
      "tinycast"
      "tencent-meeting"
      "wechat"
      "crisp"
      "ghostty"
      "visual-studio-code"
      "helium-browser"
      "iina"
      "macpacker"
      "linearmouse"
      "macshot"
      "localsend"
      "thaw@beta"
      "flclash"
      "pearcleaner"
      "utm"
      "emacs-plus-app"
      "finetune"
      "chatgpt"
      "deepseek-harness"
      "anki"
    ];
  };
}
