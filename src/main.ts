import { opisCzasu } from "./czas";

const pole = document.querySelector<HTMLInputElement>("#minuty");
const wynik = document.querySelector<HTMLOutputElement>("#wynik");

if (pole && wynik) {
  const odswiez = () => {
    wynik.textContent = opisCzasu(pole.valueAsNumber);
  };
  pole.addEventListener("input", odswiez);
  odswiez();
}
