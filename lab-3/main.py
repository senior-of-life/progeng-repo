from doubler import Doubler


class NumberForm:
    def __init__(self):
        self.doubler = Doubler()

    def read_number(self) -> float:
        number = float(input("Число: ").strip().replace(",", "."))
        if not float("-inf") < number < float("inf"):
            raise ValueError
        return number

    def submit(self) -> None:
        try:
            answer = self.doubler.process(self.read_number())
        except (EOFError, ValueError):
            answer = "Введите число."
        print(answer)


if __name__ == "__main__":
    NumberForm().submit()
