/** Zamienia minuty na zapis „1 h 30 min”. */
export function opisCzasu(minuty: number): string {
  if (!Number.isFinite(minuty) || minuty < 0) return "Podaj liczbę od 0 w górę";
  const razem = Math.round(minuty);
  const godziny = Math.floor(razem / 60);
  const reszta = razem % 60;
  if (godziny === 0) return `${reszta} min`;
  return reszta === 0 ? `${godziny} h` : `${godziny} h ${reszta} min`;
}
