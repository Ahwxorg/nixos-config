{ pkgs, ... }:
{
  services = {
    ollama = {
      enable = true;
      package = pkgs.ollama-vulkan;
      environmentVariables = {
        OLLAMA_CONTEXT_LENGTH = "8192";
      };
    };
    open-webui = {
      enable = true;
      port = 11111;
    };
    nginx.virtualHosts."robot.liv.town" = {
      forceSSL = true;
      sslCertificate = "/var/lib/acme/liv.town/cert.pem";
      sslCertificateKey = "/var/lib/acme/liv.town/key.pem";
      locations."/" = {
        # proxyPass = "http://unix:${toString config.services.anubis.instances.librey.settings.BIND}";
        proxyPass = "http://localhost:11111";
        proxyWebsockets = true;
      };
    };
  };
}
