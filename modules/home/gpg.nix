{
  services.gpg-agent = {
    enable = true;
    enableSshSupport = true;
    enableZshIntegration = true;
  };

  services.keybase.enable = true;
  programs.gpg = {
    enable = true;
    mutableKeys = false;
    mutableTrust = false;
    publicKeys = [
      {
        # own key
        source = builtins.fetchurl {
          url = "https://keybase.io/livtown/pgp_keys.asc?fingerprint=904af20ad2fd157cea8f76276d3c3d797793190c";
          sha256 = "sha256-6cJmBMe2yCRip+Id4lCaep/0H8IUfKKzmYx6ExMEeUI=";
        };
        trust = 5;
      }
      {
        # natalie
        source = builtins.fetchurl {
          url = "https://git.gay/0x6e6174/natalieee.net/raw/branch/main/website/site-data/pubkey.asc";
          sha256 = "sha256-THQRICPANA4iv4k9bKdjAc3GMbaN6FPjwxptgGMRxbc=";
        };
        trust = 5;
      }
      {
        # avery
        source = builtins.fetchurl {
          url = "https://keys.openpgp.org/vks/v1/by-fingerprint/4CC1272267890A39BA4B3A3FDE957602B43A2D60";
          sha256 = "sha256-PDad7v1/PEbNpYnTnqWiMMmXM1ac3sttJ+ucX0d/VOo=";
        };
        trust = 5;
      }
      {
        # serana
        source = builtins.fetchurl {
          url = "https://serana.dev/contact/pgp.txt";
          sha256 = "07y1x1zigxwnz9rlmm1m407f8rhqsffzpdv2vr9p3yjmx2lwcn8v";
        };
        trust = 5;
      }
      {
        # amber
        source = builtins.fetchurl {
          url = "https://catgirlforest.com/eepy.asc";
          sha256 = "07dvjmx1dmap0lmggfpn55kk1rcjrcxw3dxk710aj4z82pig3s1y";
        };
        trust = 5;
      }
      {
        # drewdevault
        source = builtins.fetchurl {
          url = "https://drewdevault.com/publickey.txt";
          sha256 = "06w7whjq9kd6a5l3qglcqmb6b2caymq4h7xx8dq35x0r5vz5cvcx";
        };
        trust = 5;
      }
      {
        # sophia
        source = builtins.fetchurl {
          url = "https://zvava.org/media/zvava.asc";
          sha256 = "1n83czilk649p83yw5krf32rry0bym4794wsycr2na7ldw9nnm93";
        };
        trust = 5;
      }
      {
        # nex
        source = builtins.fetchurl {
          url = "https://cyan.gay/static/nex.asc";
          sha256 = "1iyah5jqwhj67frz886gz3sh56p1h1ffkc8cy87bcjcw5q9nnph5";
        };
        trust = 5;
      }
      {
        # estela
        source = builtins.fetchurl {
          url = "https://keys.openpgp.org/vks/v1/by-fingerprint/0xcedba39e576bc6c21b71a64825e82bbea32bd476";
          sha256 = "855ac767c1acc0b98b82fd335d4f8090e5a2fe42d2acf515df595ea352444b7b";
        };
        trust = 5;
      }
      {
        # eden
        source = builtins.fetchurl {
          url = "https://ametrine.dev/pgp.asc";
          sha256 = "0xmjq7npzs5ns9zzyn3f4i887c4jqivsa92zmzxabzbdiwj60bmm";
        };
        trust = 5;
      }
      {
        # savana
        source = builtins.fetchurl {
          url = "https://savimagines.nl/savannahvdkolk.outlook.asc";
          sha256 = "0diljwdcm951p70jccgnxl2cb56g5jw9alz8w38pjpi34brsz54p";
        };
        trust = 5;
      }
      {
        # emilia
        source = builtins.fetchurl {
          url = "https://keys.openpgp.org/vks/v1/by-fingerprint/F77235694B43B59973C2A9311EFBE941B89BB810";
          sha256 = "1lihdyz99kq2mp1jjl5mzh9sqz1lw8jxik8gijfkcfd111wly4ls";
        };
        trust = 5;
      }
      {
        # autumn
        source = builtins.fetchurl {
          url = "https://rosebu.sh/autumn.gpg";
          sha256 = "1w3v5j2v819vyvkd08bhgwznvjx4ygaa31x2vfn80jiik1imx51i";
        };
        trust = 5;
      }
    ];
  };
}
