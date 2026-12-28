import { expect, test } from "vitest";
// @ts-expect-error skrypt w czystym JavaScripcie
import { bezWzmianek, odczytajPomysly } from "../scripts/ai.mjs";

test("odczytuje pomysły z tekstem wokół JSON-a", () => {
  const tekst =
    'Oto lista:\n```json\n[{"tytul":"A","opis":"B"},{"tytul":""}]\n```';
  expect(odczytajPomysly(tekst)).toEqual([{ tytul: "A", opis: "B" }]);
});

test("zgłasza błąd, gdy nie ma listy", () => {
  expect(() => odczytajPomysly("nie wiem")).toThrow();
});

test("rozbraja wzmianki", () => {
  expect(bezWzmianek("@claude zrób")).not.toContain("@claude");
});
