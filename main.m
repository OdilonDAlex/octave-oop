pkg load image

addpath('./models');
addpath('./views');
addpath('./repositories');
addpath('./services');
addpath('./controllers');

app = AppController(ImageService(Image("./image.png")));
app.imageService.process(Resize.getInstance(), [150, 200]).show();
