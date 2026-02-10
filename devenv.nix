{ pkgs, config, ... }:

{
  packages = [ pkgs.python3 ];

  processes.server = {
    # Expectation: when port 9000 is already in use, devenv should allocate a free port
    # (e.g. 9001) and expose it via config.processes.server.ports.http.value.
    ports.http.allocate = 9000;
    exec = ''
      echo "ALLOCATED_PORT=${toString config.processes.server.ports.http.value}"
      exec python -m http.server ${toString config.processes.server.ports.http.value}
    '';
  };
}
