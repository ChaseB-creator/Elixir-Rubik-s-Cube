# Elixir-Rubik-s-Cube
A terminal 3x3 Rubik's Cube implementation written in Elixir.

## Run

```powershell
elixir cube.exs
```

Enter moves such as `R U R' U'`, `F2`, or `B'` at the prompt. Available
commands are `scramble`, `reset`, `render`, `solved`, `help`, and `quit`.

## Non-interactive examples

```powershell
elixir cube.exs --demo
elixir cube.exs --scramble
elixir cube.exs R U R' U'
```
