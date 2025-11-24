pkg load image

graphics_toolkit("qt");

addpath("./utils");
addpath('./models');
addpath('./models/Filter');
addpath('./models/Process');
addpath('./views/UI');
addpath('./views');
addpath('./repositories');
addpath('./services');
addpath('./controllers');

app = AppController();
ScreenWidth = get(0,'screensize')(3);
ScreenHeight = get(0,'screensize')(4);
app.setUi(MainUI("Octave Project", 0.95 * ScreenWidth, 0.85 * ScreenHeight));
app.ui.render();
pause;