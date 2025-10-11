pkg load image

addpath("./Utils");
addpath('./models');
addpath('./views/UI');
addpath('./views');
addpath('./repositories');
addpath('./services');
addpath('./controllers');

app = AppController(ImageService(Image("./image.png")));
ScreenWidth = get(0,'screensize')(3);
ScreenHeight = get(0,'screensize')(4);
app.setUi(MainUI("Octave Project", 0.95 * ScreenWidth, 0.85 * ScreenHeight));
app.ui.render();
pause;