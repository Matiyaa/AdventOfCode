from pathlib import Path

# Input sits next to this file, so the script works from any working directory
INPUT = Path(__file__).with_name("input.txt")


def parse(text: str) -> list[str]:
    return text.splitlines()


def part1(data: list[str]) -> int:
    return 0


def part2(data: list[str]) -> int:
    return 0


if __name__ == "__main__":
    data = parse(INPUT.read_text())
    print("Part 1:", part1(data))
    print("Part 2:", part2(data))
