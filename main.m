pkg load image

addpath('./models');
addpath('./views');
addpath('./repositories');
addpath('./services');
addpath('./controllers');

app = AppController(ImageService(Image("./image.png")));
app.imageService.process(ConstrastTransformation.getInstance(), -50).show();
