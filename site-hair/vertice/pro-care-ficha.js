const imprimir = document.querySelector("#imprimir");
imprimir.hidden = false;
imprimir.addEventListener("click", () => window.print());
