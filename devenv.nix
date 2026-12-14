{ pkgs, ... }:
{
  packages = [
    pkgs.docker
    pkgs.kubectl
    pkgs.yaml-language-server
  ];

  devcontainer.enable = true;

  git-hooks.hooks = {
    trim-trailing-whitespace.enable = true;
    check-added-large-files.enable = true;
    shellcheck.enable = true;
    check-json.enable = true;
    check-yaml.enable = true;
    check-toml.enable = true;
    check-executables-have-shebangs.enable = true;
  };
}
