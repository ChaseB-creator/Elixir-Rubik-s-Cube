defmodule RubiksCube do
  @type color :: :white | :yellow | :green | :blue | :red | :orange
  @type face :: {
          color(), color(), color(),
          color(), color(), color(),
          color(), color(), color()
        }
  @type t :: %{
          u: face(),
          d: face(),
          f: face(),
          b: face(),
          l: face(),
          r: face()
        }
  @moves [
    :U, :U_prime, :U2,
    :D, :D_prime, :D2,
    :L, :L_prime, :L2,
    :R, :R_prime, :R2,
    :F, :F_prime, :F2,
    :B, :B_prime, :B2
  ]

  @doc "Solved Rubik's Cube."
  def new do
    %{
      u: List.duplicate(:white, 9) |> List.to_tuple(),
      d: List.duplicate(:yellow, 9) |> List.to_tuple(),
      f: List.duplicate(:green, 9) |> List.to_tuple(),
      b: List.duplicate(:blue, 9) |> List.to_tuple(),
      l: List.duplicate(:orange, 9) |> List.to_tuple(),
      r: List.duplicate(:red, 9) |> List.to_tuple()
    }
  end

  def rotate_face_cw({a, b, c, d, e, f, g, h, i}) do
    {g, d, a, h, e, b, i, f, c}
  end
  def rotate_face_ccw(face) do
    Enum.reduce(1..3, face, fn _, acc -> rotate_face_cw(acc) end)
  end

  def valid_moves, do: @moves

  def move(cube, :F) do
    %{u: u, d: d, l: l, r: r, f: f} = cube
    {u0, u1, u2, u3, u4, u5, u6, u7, u8} = u
    {d0, d1, d2, d3, d4, d5, d6, d7, d8} = d
    {l0, l1, l2, l3, l4, l5, l6, l7, l8} = l
    {r0, r1, r2, r3, r4, r5, r6, r7, r8} = r
    %{
      cube
      | f: rotate_face_cw(f),
        u: {u0, u1, u2, u3, u4, u5, l8, l5, l2},
        r: {u6, r1, r2, u7, r4, r5, u8, r7, r8},
        d: {r6, r3, r0, d3, d4, d5, d6, d7, d8},
        l: {l0, l1, d0, l3, l4, d1, l6, l7, d2}
    }
  end
  def move(cube, :F_prime), do: Enum.reduce(1..3, cube, fn _, acc -> move(acc, :F) end)
  def move(cube, :F2), do: move(move(cube, :F), :F)

  def move(cube, :U) do
    %{u: u, l: l, r: r, f: f, b: b} = cube
    {f0, f1, f2, _f3, _f4, _f5, _f6, _f7, _f8} = f
    {r0, r1, r2, _r3, _r4, _r5, _r6, _r7, _r8} = r
    {b0, b1, b2, _b3, _b4, _b5, _b6, _b7, _b8} = b
    {l0, l1, l2, _l3, _l4, _l5, _l6, _l7, _l8} = l

    %{
      cube
      | u: rotate_face_cw(u),
        f: {r0, r1, r2, elem(f, 3), elem(f, 4), elem(f, 5), elem(f, 6), elem(f, 7), elem(f, 8)},
        r: {b0, b1, b2, elem(r, 3), elem(r, 4), elem(r, 5), elem(r, 6), elem(r, 7), elem(r, 8)},
        b: {l0, l1, l2, elem(b, 3), elem(b, 4), elem(b, 5), elem(b, 6), elem(b, 7), elem(b, 8)},
        l: {f0, f1, f2, elem(l, 3), elem(l, 4), elem(l, 5), elem(l, 6), elem(l, 7), elem(l, 8)}
    }
  end
  def move(cube, :U_prime), do: Enum.reduce(1..3, cube, fn _, acc -> move(acc, :U) end)
  def move(cube, :U2), do: move(move(cube, :U), :U)

  def move(cube, :D) do
    %{d: d, l: l, r: r, f: f, b: b} = cube
    {f6, f7, f8} = {elem(f, 6), elem(f, 7), elem(f, 8)}
    {l6, l7, l8} = {elem(l, 6), elem(l, 7), elem(l, 8)}
    {b6, b7, b8} = {elem(b, 6), elem(b, 7), elem(b, 8)}
    {r6, r7, r8} = {elem(r, 6), elem(r, 7), elem(r, 8)}

    %{
      cube
      | d: rotate_face_cw(d),
        f: put_row(f, 2, l6, l7, l8),
        l: put_row(l, 2, b6, b7, b8),
        b: put_row(b, 2, r6, r7, r8),
        r: put_row(r, 2, f6, f7, f8)
    }
  end
  def move(cube, :D_prime), do: Enum.reduce(1..3, cube, fn _, acc -> move(acc, :D) end)
  def move(cube, :D2), do: move(move(cube, :D), :D)

  def move(cube, :R) do
    %{u: u, d: d, r: r, f: f, b: b} = cube
    {u2, u5, u8} = {elem(u, 2), elem(u, 5), elem(u, 8)}
    {f2, f5, f8} = {elem(f, 2), elem(f, 5), elem(f, 8)}
    {d2, d5, d8} = {elem(d, 2), elem(d, 5), elem(d, 8)}
    {b0, b3, b6} = {elem(b, 0), elem(b, 3), elem(b, 6)}

    %{
      cube
      | r: rotate_face_cw(r),
        u: put_col(u, 2, f2, f5, f8),
        f: put_col(f, 2, d2, d5, d8),
        d: put_col(d, 2, b6, b3, b0),
        b: put_col(b, 0, u8, u5, u2)
    }
  end
  def move(cube, :R_prime), do: Enum.reduce(1..3, cube, fn _, acc -> move(acc, :R) end)
  def move(cube, :R2), do: move(move(cube, :R), :R)

  def move(cube, :L) do
    %{u: u, d: d, l: l, f: f, b: b} = cube
    {u0, u3, u6} = {elem(u, 0), elem(u, 3), elem(u, 6)}
    {f0, f3, f6} = {elem(f, 0), elem(f, 3), elem(f, 6)}
    {d0, d3, d6} = {elem(d, 0), elem(d, 3), elem(d, 6)}
    {b2, b5, b8} = {elem(b, 2), elem(b, 5), elem(b, 8)}

    %{
      cube
      | l: rotate_face_cw(l),
        u: put_col(u, 0, b8, b5, b2),
        f: put_col(f, 0, u0, u3, u6),
        d: put_col(d, 0, f0, f3, f6),
        b: put_col(b, 2, d6, d3, d0)
    }
  end
  def move(cube, :L_prime), do: Enum.reduce(1..3, cube, fn _, acc -> move(acc, :L) end)
  def move(cube, :L2), do: move(move(cube, :L), :L)

  def move(cube, :B) do
    %{u: u, d: d, l: l, r: r, b: b} = cube
    {u0, u1, u2} = {elem(u, 0), elem(u, 1), elem(u, 2)}
    {r2, r5, r8} = {elem(r, 2), elem(r, 5), elem(r, 8)}
    {d6, d7, d8} = {elem(d, 6), elem(d, 7), elem(d, 8)}
    {l0, l3, l6} = {elem(l, 0), elem(l, 3), elem(l, 6)}

    %{
      cube
      | b: rotate_face_cw(b),
        u: put_row(u, 0, r2, r5, r8),
        r: put_col(r, 2, d8, d7, d6),
        d: put_row(d, 2, l0, l3, l6),
        l: put_col(l, 0, u2, u1, u0)
    }
  end
  def move(cube, :B_prime), do: Enum.reduce(1..3, cube, fn _, acc -> move(acc, :B) end)
  def move(cube, :B2), do: move(move(cube, :B), :B)

  def move(cube, move_name) when is_binary(move_name) do
    case parse_moves(move_name) do
      [move] -> move(cube, move)
      moves -> apply_moves(cube, moves)
    end
  end
  def move(cube, _move), do: cube

  defp put_row(face, 0, a, b, c), do: {a, b, c, elem(face, 3), elem(face, 4), elem(face, 5), elem(face, 6), elem(face, 7), elem(face, 8)}
  defp put_row(face, 2, a, b, c), do: {elem(face, 0), elem(face, 1), elem(face, 2), elem(face, 3), elem(face, 4), elem(face, 5), a, b, c}

  defp put_col(face, 0, a, b, c), do: {a, elem(face, 1), elem(face, 2), b, elem(face, 4), elem(face, 5), c, elem(face, 7), elem(face, 8)}
  defp put_col(face, 2, a, b, c), do: {elem(face, 0), elem(face, 1), a, elem(face, 3), elem(face, 4), b, elem(face, 6), elem(face, 7), c}

  # Scrambling & Movement Pipelines
  def apply_moves(cube, moves) when is_list(moves) do
    Enum.reduce(moves, cube, fn m, acc -> move(acc, m) end)
  end
  def scramble(cube, length \\ 20) do
    random_moves = Enum.map(1..length, fn _ -> Enum.random(@moves) end)
    {apply_moves(cube, random_moves), random_moves}
  end

  def parse_moves(text) when is_binary(text) do
    text
    |> String.upcase()
    |> String.replace(",", " ")
    |> String.split(~r/\s+/, trim: true)
    |> Enum.flat_map(&expand_move_text/1)
  end

  defp expand_move_text(token) do
    case token do
      "U" -> [:U]
      "U'" -> [:U_prime]
      "U2" -> [:U2]
      "D" -> [:D]
      "D'" -> [:D_prime]
      "D2" -> [:D2]
      "L" -> [:L]
      "L'" -> [:L_prime]
      "L2" -> [:L2]
      "R" -> [:R]
      "R'" -> [:R_prime]
      "R2" -> [:R2]
      "F" -> [:F]
      "F'" -> [:F_prime]
      "F2" -> [:F2]
      "B" -> [:B]
      "B'" -> [:B_prime]
      "B2" -> [:B2]
      _ -> []
    end
  end

  def solved?(cube) do
    Enum.all?(Map.values(cube), fn face ->
      face |> Tuple.to_list() |> Enum.uniq() |> length() == 1
    end)
  end

  # Terminal Visualizer
  def render(cube) do
    c = fn color ->
      case color do
        :white -> "W"
        :yellow -> "Y"
        :green -> "G"
        :blue -> "B"
        :orange -> "O"
        :red -> "R"
      end
    end

    row = fn face, r ->
      idx = r * 3

      "#{c.(elem(face, idx))} #{c.(elem(face, idx + 1))} #{c.(elem(face, idx + 2))}"
    end

    # UP Face
    IO.puts("      " <> row.(cube.u, 0))
    IO.puts("      " <> row.(cube.u, 1))
    IO.puts("      " <> row.(cube.u, 2))

    # Middle Layer (L, F, R, B)
    for r <- 0..2 do
      IO.puts(
        "#{row.(cube.l, r)}  #{row.(cube.f, r)}  #{row.(cube.r, r)}  #{row.(cube.b, r)}"
      )
    end

    # DOWN Face
    IO.puts("      " <> row.(cube.d, 0))
    IO.puts("      " <> row.(cube.d, 1))
    IO.puts("      " <> row.(cube.d, 2))
  end

  def run(args \\ System.argv()) do
    cube = new()

    cond do
      args == ["--test"] ->
        run_tests()

      args == [] ->
        IO.puts("Rubik's Cube - Interactive Mode")
        IO.puts("Moves: U D L R F B + ' or 2 (example: R U R' U')")
        IO.puts("Commands: scramble, reset, solved, render, help, quit")
        interactive(cube)

      args == ["--demo"] ->
        IO.puts("Initial Solved State:")
        render(cube)
        cube = apply_moves(cube, [:R, :U, :R_prime, :U_prime])
        IO.puts("\nAfter R U R' U':")
        render(cube)

      args == ["--scramble"] ->
        {scrambled, moves} = scramble(cube)
        IO.puts("Scramble: " <> Enum.map_join(moves, " ", &atom_to_text/1))
        render(scrambled)

      true ->
        moves = Enum.flat_map(args, fn arg -> parse_moves(arg) end)
        render(apply_moves(cube, moves))
    end
  end

  defp atom_to_text(:U_prime), do: "U'"
  defp atom_to_text(:D_prime), do: "D'"
  defp atom_to_text(:L_prime), do: "L'"
  defp atom_to_text(:R_prime), do: "R'"
  defp atom_to_text(:F_prime), do: "F'"
  defp atom_to_text(:B_prime), do: "B'"
  defp atom_to_text(move), do: Atom.to_string(move)

  defp run_tests do
    solved = new()

    face_moves =
      Enum.map([:U, :D, :L, :R, :F, :B], fn face ->
        normal = Atom.to_string(face) |> String.to_atom()
        prime = String.to_atom("#{Atom.to_string(face)}_prime")
        two = String.to_atom("#{Atom.to_string(face)}2")

        four_turns = Enum.reduce(1..4, solved, fn _, cube -> move(cube, normal) end)
        inverse = solved |> move(normal) |> move(prime)
        half_turn = solved |> move(normal) |> move(normal)

        unless solved == four_turns do
          raise "Four #{Atom.to_string(normal)} turns did not restore the cube"
        end

        unless solved == inverse do
          raise "#{Atom.to_string(normal)} and #{Atom.to_string(prime)} were not inverses"
        end

        unless half_turn == move(solved, two) do
          raise "#{Atom.to_string(face)}2 did not equal two #{Atom.to_string(face)} turns"
        end

        color_counts =
          solved
          |> Map.values()
          |> Enum.flat_map(&Tuple.to_list/1)
          |> Enum.frequencies()

        applied_counts =
          move(solved, normal)
          |> Map.values()
          |> Enum.flat_map(&Tuple.to_list/1)
          |> Enum.frequencies()

        unless color_counts == applied_counts do
          raise "#{Atom.to_string(normal)} changed the sticker multiset"
        end

        face
      end)

    IO.puts("Move tests passed: #{Enum.join(face_moves, ", ")}")
    IO.puts("Verified four-turn cycles, inverses, 180-degree moves, and sticker preservation.")
  end

  defp interactive(cube) do
    case IO.gets("cube> ") do
      :eof ->
        :ok
      {:error, _reason} ->
        :ok
      input ->
        case String.trim(input) do
          "" ->
            interactive(cube)
          command when command in ["quit", "exit", "q"] ->
            IO.puts("Goodbye!")
          "reset" ->
            IO.puts("Cube reset.")
            interactive(new())
          "render" ->
            render(cube)
            interactive(cube)
          "solved" ->
            IO.puts(if solved?(cube), do: "The cube is solved.", else: "The cube is not solved.")
            interactive(cube)
          "scramble" ->
            {scrambled, moves} = scramble(cube)
            IO.puts("Scramble: " <> Enum.map_join(moves, " ", &atom_to_text/1))
            render(scrambled)
            interactive(scrambled)
          "help" ->
            IO.puts("Moves: U U' U2 D D' D2 L L' L2 R R' R2 F F' F2 B B' B2")
            IO.puts("You may enter several moves at once, separated by spaces.")
            interactive(cube)
          text ->
            moves = parse_moves(text)

            if moves == [] do
              IO.puts("Unknown command or move. Type 'help' for the move list.")
              interactive(cube)
            else
              next_cube = apply_moves(cube, moves)
              IO.puts("Applied: " <> text)
              render(next_cube)
              interactive(next_cube)
            end
        end
    end
  end
end

RubiksCube.run()
