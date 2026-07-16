import settings;
// import size10;

// Настраиваем адекватные параметры по умолчанию
settings.outformat = "pdf";
settings.inlinetex = false;
settings.tex = "lualatex";
settings.prc = false;
// Это нужно для каждой конкретной картинки переопределять
settings.render = 5;
unitsize(1cm);

// Ругается, что функции нет, или pt не задан
defaultpen(fontsize(10pt));
// Функция file читает содержимое файла как одну строку
texpreamble(file("preamble.tex"));

// Должна быть в самом конце, потому что
// стирает переменные окружения
// вообще лучше отдельно выполнять уже в asy файле
// Включает/отключает локаль
// locale("ru_RU.UTF-8");