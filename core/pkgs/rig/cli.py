import subprocess
import typer
import os

rig = typer.Typer(
    name="rig",
    add_completion=False,
)

nix = typer.Typer(name="nix")
rig.add_typer(nix)

@nix.command()
def rebuild():
    subprocess.run(
        ["sudo", "nixos-rebuild", "switch"],
        check=True,
    )

@nix.command()
def update():
    token = subprocess.run(
        ["gh", "auth", "token"],
        capture_output=True, text=True, check=True,
    ).stdout.strip()

    env = os.environ.copy()
    env["NIX_CONFIG"] = f"access-tokens = github.com={token}"

    subprocess.run(
        ["nix", "flake", "update"],
        env=env, check=True,
    )

@nix.command()
def profiles():
    result = subprocess.run(
        ["sudo", "nix-env", "--list-generations", "--profile", "/nix/var/nix/profiles/system"],
        check=True,
        capture_output=True,
        text=True,
    )
    print(result.stdout)

@nix.command()
def gc():
    subprocess.run(
        ["sudo", "nix-collect-garbage", "-d"],
        check=True,
    )
