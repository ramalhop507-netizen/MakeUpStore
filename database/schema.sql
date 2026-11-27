CREATE DATABASE IF NOT EXISTS makeupstore CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE makeupstore;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS pedido_itens; DROP TABLE IF EXISTS pedidos; DROP TABLE IF EXISTS produtos; DROP TABLE IF EXISTS categorias; DROP TABLE IF EXISTS usuarios;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE usuarios(id INT AUTO_INCREMENT PRIMARY KEY,nome VARCHAR(120) NOT NULL,email VARCHAR(160) UNIQUE NOT NULL,senha VARCHAR(255) NOT NULL,tipo ENUM('cliente','admin') DEFAULT 'cliente');
CREATE TABLE categorias(id INT AUTO_INCREMENT PRIMARY KEY,nome VARCHAR(80) NOT NULL);
CREATE TABLE produtos(id INT AUTO_INCREMENT PRIMARY KEY,categoria_id INT NULL,nome VARCHAR(140) NOT NULL,descricao TEXT,preco DECIMAL(10,2) NOT NULL,estoque INT NOT NULL DEFAULT 0,imagem TEXT,ativo TINYINT DEFAULT 1,FOREIGN KEY(categoria_id) REFERENCES categorias(id) ON DELETE SET NULL);
CREATE TABLE pedidos(id INT AUTO_INCREMENT PRIMARY KEY,usuario_id INT NOT NULL,total DECIMAL(10,2) NOT NULL,pagamento VARCHAR(30) NOT NULL,status VARCHAR(30) DEFAULT 'Confirmado',criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(usuario_id) REFERENCES usuarios(id));
CREATE TABLE pedido_itens(id INT AUTO_INCREMENT PRIMARY KEY,pedido_id INT NOT NULL,produto_id INT NOT NULL,nome_produto VARCHAR(140) NOT NULL,quantidade INT NOT NULL,preco_unitario DECIMAL(10,2) NOT NULL,FOREIGN KEY(pedido_id) REFERENCES pedidos(id) ON DELETE CASCADE,FOREIGN KEY(produto_id) REFERENCES produtos(id));
INSERT INTO categorias(nome) VALUES('Rosto'),('Olhos'),('Lábios'),('Skincare'),('Acessórios');
INSERT INTO produtos(categoria_id,nome,descricao,preco,estoque,imagem) VALUES
(1,'Base Líquida Velvet','Base de acabamento natural.',49.90,20,'https://images.unsplash.com/photo-1631214540242-6f0f2f5f6f4b?w=600'),
(1,'Blush Rosé','Blush em pó de cor suave.',29.90,25,'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=600'),
(2,'Paleta de Sombras','Paleta de tons neutros.',59.90,15,'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=600'),
(3,'Gloss Brilho','Gloss labial com brilho delicado.',24.90,30,'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=600'),
(4,'Hidratante Facial','Hidratação leve para o dia a dia.',39.90,18,'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=600'),
(5,'Kit de Pincéis','Kit básico de pincéis.',44.90,12,'https://images.unsplash.com/photo-1526045478516-99145907023c?w=600');
INSERT INTO usuarios(nome,email,senha,tipo) VALUES('Administrador','admin@makeupstore.com','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','admin');
