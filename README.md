# automata-and-formal-languages
Reports for Automata and Formal Languages at Tohoku Univ.

## Structure
```
.
├── flake.nix, flake.lock, .envrc   # Nix dev environment (shared)
├── .latexmkrc                      # latexmk settings (shared)
├── preamble.tex                    # LaTeX preamble (shared)
├── report01/
│   ├── .latexmkrc                  # loads ../.latexmkrc
│   ├── main.tex
│   ├── problems/
│   └── out/main.pdf
└── report02/ ...
```

## Usage
To use this repository, you should install `Nix` and `direnv`.
I recommend you to install Nix by `nix-installer` because it can automatically enables the function of `flakes`. Also, `direnv` should be managed by `Home Manager` which is a Nix Library to manage your environment.

## Build
This repository expects to use `latexmk` (with LuaLaTeX) as the LaTeX compiler. All settings live in `.latexmkrc`, so any editor works as long as it runs `latexmk`.

```sh
cd report01
latexmk main.tex   # -> report01/out/main.pdf
```

Each `reportXX/.latexmkrc` just loads the shared `../.latexmkrc`, which also adds the repository root to `TEXINPUTS` so that `\input{preamble}` resolves to the shared `preamble.tex`.

## Adding a new report
1. Create `reportXX/` with `main.tex` and `problems/`.
2. Copy `report01/.latexmkrc` into it.
