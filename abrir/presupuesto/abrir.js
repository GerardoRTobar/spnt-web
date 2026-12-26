// El aviso trae un solo enlace para todos los idiomas: el texto sale del idioma del iPhone.
const textos = {
  en: ['Your budget is waiting in spnt', 'If the app didn’t open by itself, tap the button.', 'Open Budget', 'How to create a budget', 'How to create a savings goal'],
  pt: ['Seu orçamento está esperando no spnt', 'Se o app não abriu sozinho, toque no botão.', 'Abrir Orçamento', 'Como criar um orçamento', 'Como criar uma meta de economia'],
  fr: ['Ton budget t’attend dans spnt', 'Si l’app ne s’est pas ouverte toute seule, touche le bouton.', 'Ouvrir le budget', 'Comment créer un budget', 'Comment créer un objectif d’épargne'],
  de: ['Dein Budget wartet in spnt', 'Falls sich die App nicht von selbst geöffnet hat, tippe auf den Button.', 'Budget öffnen', 'So erstellst du ein Budget', 'So erstellst du ein Sparziel'],
  ru: ['Твой бюджет ждёт в spnt', 'Если приложение не открылось само, нажми кнопку.', 'Открыть бюджет', 'Как создать бюджет', 'Как создать цель накоплений'],
};
const idioma = navigator.language.slice(0, 2).toLowerCase();
const t = textos[idioma];
if (t) {
  document.documentElement.lang = idioma;
  ['titulo', 'texto', 'abrir', 'guia-presupuesto', 'guia-metas'].forEach((id, i) => {
    document.getElementById(id).textContent = t[i];
  });
  for (const id of ['guia-presupuesto', 'guia-metas']) {
    const a = document.getElementById(id);
    a.href = `/${idioma}${a.getAttribute('href')}`;
  }
}
location.href = document.getElementById('abrir').href;
