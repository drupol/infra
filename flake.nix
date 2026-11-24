{
  outputs =
    args:
    let
      inputs = ((import ./.tack) { overrides = args.tackOverrides or { }; }) // {
        inherit (args) self;
      };

    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
