{
  den.aspects.ai-ollama = {
    nixos = {
      services = {
        ollama = {
          enable = true;

          environmentVariables = {
            OLLAMA_CONTEXT_LENGTH = "32768";
          };

          host = "0.0.0.0";
          openFirewall = true;
        };
      };
    };
  };
}
