# Advent of Code 2026

## Running a solution

### Solution 01

Start IEx and load the helper, solution, and test modules:

```sh
iex -r file_helper.ex -r solution_01.ex -r test_01.ex
```

Then run the `DustyShedTest` test functions from IEx:

```elixir
DustyShedTest.test_example_01()
DustyShedTest.test_solution_01()
DustyShedTest.test_example_02()
DustyShedTest.test_solution_02()
```

Each function returns `true` when the result is correct.

### Solution 02

From the repository root, start IEx with the helper, solution, and test modules loaded.

```sh
iex -r file_helper.ex -r solution_02.ex -r test_02.ex
```

In IEx, run the four examples and the puzzle input for each part. Each call should return `true`.

```elixir
# Part 1
FulminatingFarmlandTest.test_example_01()
FulminatingFarmlandTest.test_example_02()
FulminatingFarmlandTest.test_example_03()
FulminatingFarmlandTest.test_example_04()
FulminatingFarmlandTest.test_solution_01()

# Part 2
FulminatingFarmlandTest.test_solution_02_example_01()
FulminatingFarmlandTest.test_solution_02_example_02()
FulminatingFarmlandTest.test_solution_02_example_03()
FulminatingFarmlandTest.test_solution_02_example_04()
FulminatingFarmlandTest.test_solution_02()
```
