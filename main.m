pkg load image

addpath('./models');
addpath('./views');
addpath('./repositories');
addpath('./services');
addpath('./controllers');

app = AppController(ImageService(Image("./image.png")));
app.imageService.filter(SmoothFilter.getInstance(), "guassian").show();