# HSE ACOS — Shell Scripts Homework hw7

Solutions for the [Workshop: Shell Scripts](https://andrewt0301.github.io/hse-acos-course/part2os/06_Processes/bash.html) homework.

## Files

### `c8`
Asks the user for a name and prints a welcome message.
- If a name is entered → `Hello, <name>!`
- If nothing is entered (e.g. Ctrl-D without pressing Enter) → `Hello, tmpuser?`

Research answers:
- `read` returns exit status **0** while it reads a line successfully, and a **non-zero** status on end-of-file (no Enter pressed).
- The trailing newline of `echo` is suppressed with `printf` (or `echo -n`), keeping the prompt and the input on one line.

```
$ ./c8
Enter your name: Spot
Hello, Spot!
$ ./c8
Enter your name:
Hello, tmpuser?
```

### `sumsum.sh`
- `sum()` sums any number of arguments; returns **0** on any error (e.g. a non-number).
- All error messages are redirected to `/dev/null`.
- Reads two lines of numbers and prints whether their sums are `Equal` or `Not equal` (two `0` results, including ones caused by errors, count as equal).

```
$ ./sumsum.sh
1 3 5
2 4 6
Not equal
```

## Usage
```
chmod +x c8 sumsum.sh
./c8
./sumsum.sh
```
