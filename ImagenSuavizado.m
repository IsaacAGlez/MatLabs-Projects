T = imread('cameraman.tif');
G = im2double(T);
figure; imshow(G); title('Imagen en escala de grises (G)');
[m,n] = size(G);
fprintf("Tamaño: %d x %d (dimesión vectorial = %d)\n", m, n, m*n);
h = fspecial('motion', 10, 45); % Movimiento de 10 píxeles a 45 grados
Imotion = imfilter(G, h);
figure;
subplot(1,2,1); imshow(G); title('Original');
subplot(1,2,2); imshow(Imotion); title('Efecto Suavisado');