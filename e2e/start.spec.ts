import { expect, test } from "@playwright/test";

test("strona działa i nie zgłasza błędów", async ({ page }) => {
  const bledy: string[] = [];
  page.on("pageerror", (blad) => bledy.push(blad.message));
  page.on("console", (wpis) => {
    if (wpis.type() === "error") bledy.push(wpis.text());
  });

  await page.goto("/");
  await expect(page.getByRole("heading", { level: 1 })).toBeVisible();
  await page.getByLabel("Minuty").fill("125");
  await expect(page.locator("#wynik")).toHaveText("2 h 5 min");

  const szerokosc = await page.evaluate(
    () =>
      document.documentElement.scrollWidth -
      document.documentElement.clientWidth,
  );
  expect(
    szerokosc,
    "strona nie może przewijać się w poziomie",
  ).toBeLessThanOrEqual(0);
  expect(bledy).toEqual([]);
});
