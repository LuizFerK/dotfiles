_:

{
  xdg.desktopEntries = {
    plateau = {
      name = "Plateau";
      comment = "Review GUI";
      exec = "nix run /home/luiz/apps/plateau";
      icon = "/home/luiz/apps/plateau/public/logo.png";
      categories = [
        "Development"
        "Utility"
      ];
      terminal = false;
      type = "Application";
    };

    nixpkgs = {
      name = "Nixpkgs";
      exec = "xdg-open https://search.nixos.org/packages";
      icon = "/home/luiz/.dotfiles/assets/icons/nix.png";
      terminal = false;
      categories = [ "Network" ];
    };

    rbov-git = {
      name = "Rbov Git";
      exec = "xdg-open https://github.com/GranterOrg/radarbov-web/tree/dev";
      icon = "/home/luiz/.dotfiles/assets/icons/rbov.png";
      terminal = false;
      categories = [ "Development" ];
    };

    rbov-pulls = {
      name = "Rbov Pulls";
      exec = "xdg-open https://github.com/GranterOrg/radarbov-web/pulls";
      icon = "/home/luiz/.dotfiles/assets/icons/rbov.png";
      terminal = false;
      categories = [ "Development" ];
    };

    rbov-actions = {
      name = "Rbov Actions";
      exec = "xdg-open https://github.com/GranterOrg/radarbov-web/actions";
      icon = "/home/luiz/.dotfiles/assets/icons/rbov.png";
      terminal = false;
      categories = [ "Development" ];
    };

    rbov-board = {
      name = "Rbov Board";
      exec = ''xdg-open "https://github.com/orgs/GranterOrg/projects/28/views/1?filterQuery=assignee%%3A%%40me"'';
      icon = "/home/luiz/.dotfiles/assets/icons/rbov.png";
      terminal = false;
      categories = [ "Development" ];
    };

    youtube = {
      name = "YouTube";
      exec = "google-chrome-stable --app=https://www.youtube.com/";
      icon = "/home/luiz/.dotfiles/assets/icons/youtube.png";
      terminal = false;
      categories = [ "AudioVideo" ];
      settings.StartupWMClass = "chrome-www.youtube.com__-Default";
    };

    zelo = {
      name = "Zelo";
      comment = "Organizador pessoal do dia a dia";
      exec = "google-chrome-stable --app=https://cash-app-xi-six.vercel.app/";
      icon = "/home/luiz/.dotfiles/assets/icons/zelo.png";
      terminal = false;
      categories = [ "Office" ];
      settings.StartupWMClass = "chrome-cash-app-xi-six.vercel.app__-Default";
    };
  };
}
