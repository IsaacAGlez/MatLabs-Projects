T = imread('cameraman.tif');
G = im2double(T);
figure; imshow(G); title('Imagen en escala de grises (G)');
[m,n] = size(G);
fprintf("Tamaño: %d x %d (dimesión vectorial = %d)\n", m, n, m*n);
Igray = G;
Igray = imgaussfilt(Igray, 2); % Aplica un filtro gaussiano con sigma=2
figure;
subplot(1,2,1); imshow(G); title ('Original');
subplot(1,2,2); imshow(Igray); title ('Efecto Gaussiano');