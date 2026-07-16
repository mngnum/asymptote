// Набор цветов
pen OxfordBlue = rgb("#070F34");
pen Zaffre = rgb("#0313A6");
pen DarkViolet = rgb("#9201CB");
pen HollywoodCerise = rgb("#F715AB");
pen FluorescentCyan = rgb("#34EDF3");

pen[] pallet = {
  rgb("#112E81"), // 0
  rgb("#4647AE"), // 1
  rgb("#4382DF"), // 2
  rgb("#AACCD6"), // 3
  rgb("#2F2FE4"), // 4
  rgb("#162E93"), // 5
  rgb("#1A1953"), // 6
  rgb("#080616")  // 7
};

// Набор перьев для заполнения и рисования
pen line_thin  = black+0.2bp;
pen line_norm  = black+0.5bp;
pen line_thick = black+1.0bp;

pen surface_grey = lightgrey+opacity(.8);
pen surface_red = lightred+opacity(.8);
pen surface_blue = pallet[4]+opacity(.8);