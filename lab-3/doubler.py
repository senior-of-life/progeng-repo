class Doubler:
    def process(self, number: float) -> str:
        if self.is_zero(number):
            return "Введён 0."
        result = self.double(number)
        if result in (float("-inf"), float("inf")):
            return "Результат слишком велик."
        return str(result).removesuffix(".0")

    def is_zero(self, number: float) -> bool:
        return number == 0

    def double(self, number: float) -> float:
        return number * 2
