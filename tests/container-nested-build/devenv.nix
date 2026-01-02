{
  pkgs,
  inputs,
  ...
}: {
  # Include the locally-built devenv CLI
  packages = [
    inputs.devenv-flake.packages.${pkgs.stdenv.system}.devenv
    pkgs.cacert
  ];

  env = {
    SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
    NIX_SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
  };
}
