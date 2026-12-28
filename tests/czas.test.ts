import { expect, test } from "vitest";
import { opisCzasu } from "../src/czas";

test.each([
  [0, "0 min"],
  [59, "59 min"],
  [60, "1 h"],
  [90, "1 h 30 min"],
  [119.6, "2 h"],
])("%s minut to %s", (minuty, opis) => {
  expect(opisCzasu(minuty)).toBe(opis);
});

test.each([-1, Number.NaN, Number.POSITIVE_INFINITY])(
  "odrzuca %s",
  (minuty) => {
    expect(opisCzasu(minuty)).toBe("Podaj liczbę od 0 w górę");
  },
);
