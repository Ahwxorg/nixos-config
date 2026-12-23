{ config, pkgs, ... }:
{
  services.nextcloud = {
    enable = true;
    home = "/spinners/applications/nextcloud2";
    caching.apcu = true;
    configureRedis = true;
    caching.redis = true;
    package = pkgs.nextcloud35;
    hostName = "cloud.liv.town";
    appstoreEnable = false;
    autoUpdateApps.enable = false;
    https = true;
    maxUploadSize = "10G";
    extraAppsEnable = true;
    extraApps = {
      inherit (config.services.nextcloud.package.packages.apps)
        contacts
        calendar
        groupfolders
        user_oidc
        ;
    };
    config = {
      # adminuser = "root";
      # adminpassFile = config.sops.secrets.nextcloudPassword.path; # no longer has effect since 26.11
      dbtype = "sqlite";
    };
    settings = {
      appstoreenabled = false;
      mail_smtpmode = "smtp";
      mail_sendmailmode = "smtp";
      mail_from_address = "noreply";
      mail_domain = "liv.town";
      mail_smtptimeout = 30;
      mail_smtphost = "smtp.migadu.com";
      mail_smtpport = 465;
      mail_smtpname = "notifications@liv.town";
      # mail_smtppassword = config.sops.secrets.systemMailerPassword.path;
      mail_smtpauth = true;
      mail_smtpsecure = "ssl";
      trusted_domains = [ "cloud.liv.town" ];
      enabledPreviewProviders = [
        "OC\\Preview\\BMP"
        "OC\\Preview\\GIF"
        "OC\\Preview\\JPEG"
        "OC\\Preview\\Krita"
        "OC\\Preview\\MarkDown"
        "OC\\Preview\\MP3"
        "OC\\Preview\\OpenDocument"
        "OC\\Preview\\PNG"
        "OC\\Preview\\TXT"
        "OC\\Preview\\XBitmap"
        "OC\\Preview\\HEIC"
      ];
    };
  };
  services.nginx.virtualHosts.${config.services.nextcloud.hostName} = {
    forceSSL = true;
    sslCertificate = "/var/lib/acme/liv.town/cert.pem";
    sslCertificateKey = "/var/lib/acme/liv.town/key.pem";
  };
  systemd.services = {
    nextcloud-custom-config = {
      path = [ config.services.nextcloud.occ ];
      script = ''
        nextcloud-occ theming:config name "livnet"
        # nextcloud-occ theming:config description "liv to your fullest"
        nextcloud-occ theming:config url "https://cloud.liv.town";
        # nextcloud-occ theming:config privacyUrl "https://liv.town/privacy";
        nextcloud-occ theming:config color "#cda5ef";
      '';
      # nextcloud-occ theming:config logo ${./logo.png}
      after = [ "nextcloud-setup.service" ];
      wantedBy = [ "multi-user.target" ];
    };

    nextcloud-ldap-config = {
      path = [ config.services.nextcloud.occ ];
      after = [
        "nextcloud-setup.service"
        "lldap.service"
      ];
      requires = [ "nextcloud-setup.service" ];
      wantedBy = [ "multi-user.target" ];
      serviceConfig.Type = "oneshot";
      script = ''
        set -eu
        nextcloud-occ app:enable user_ldap
        nextcloud-occ ldap:show-config s01 >/dev/null 2>&1 || nextcloud-occ ldap:create-empty-config

        set_ldap() { nextcloud-occ ldap:set-config s01 "$1" "$2"; }
        base="dc=livtown,dc=xyz"
        member="(memberOf=cn=nextcloud_users,ou=groups,$base)"

        set_ldap ldapHost "ldap://127.0.0.1"
        set_ldap ldapPort 3890
        set_ldap ldapAgentName "uid=nextcloud_bind,ou=people,$base"
        set_ldap ldapAgentPassword "$(cat ${config.sops.secrets.nextcloudLdapPassword.path})"
        set_ldap ldapBase "$base"
        set_ldap ldapBaseUsers "ou=people,$base"
        set_ldap ldapBaseGroups "ou=groups,$base"

        set_ldap ldapUserFilter "(&(objectclass=person)$member)"
        set_ldap ldapLoginFilter "(&(objectclass=person)$member(uid=%uid))"
        set_ldap ldapExpertUsernameAttr user_id
        set_ldap ldapUserDisplayName displayname
        set_ldap ldapEmailAttribute mail

        set_ldap ldapGroupFilter "(objectclass=groupOfUniqueNames)"
        set_ldap ldapGroupDisplayName cn
        set_ldap ldapGroupMemberAssocAttr uniqueMember

        set_ldap ldapConfigurationActive 1

        nextcloud-occ ldap:promote-group --yes lldap_admin
      '';
    };
  };

}
