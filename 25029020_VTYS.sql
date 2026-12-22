
CREATE DATABASE Lab_250291020;
GO

USE Lab_250291020;
GO
CREATE TABLE Ogrenciler (
    OgrenciID INT PRIMARY KEY,
    Ad NVARCHAR(50),
    Soyad NVARCHAR(50),
    Bolum NVARCHAR(50),
    Sinif INT,
    DogumTarihi DATE
);
CREATE TABLE Dersler (
    DersID INT PRIMARY KEY,
    DersAdi NVARCHAR(100),
    Kredi INT,
    Donem NVARCHAR(10)
);
CREATE TABLE Notlar (
    NotID INT PRIMARY KEY,
    OgrenciID INT,
    DersID INT,
    Vize INT NOT NULL,
    Final INT NOT NULL,
    FOREIGN KEY (OgrenciID) REFERENCES Ogrenciler(OgrenciID),
    FOREIGN KEY (DersID) REFERENCES Dersler(DersID)
);
INSERT INTO Ogrenciler VALUES
(250291020, N'Safa', N'Yigit', N'Yapay Zeka ve Veri Mühendisliği', 2, '2007-07-26'),
(2, N'Ahmet', N'Yılmaz', N'Yapay Zeka ve Veri Mühendisliği', 2, '2005-03-12'),
(3, N'Ali', N'Kaya', N'Yapay Zeka ve Veri Mühendisliği', 2, '2005-05-15'),
(4, N'Mehmet', N'Demir', N'Bilgisayar Mühendisliği', 1, '2006-04-10'),
(5, N'Ayşe', N'Çelik', N'Yazılım Mühendisliği', 2, '2005-06-20'),
(6, N'Zeynep', N'Şahin', N'Yapay Zeka ve Veri Mühendisliği', 2, '2005-07-15'),
(7, N'Emre', N'Arslan', N'Bilgisayar Mühendisliği', 3, '2004-08-21'),
(8, N'Elif', N'Koç', N'Yazılım Mühendisliği', 1, '2006-09-12'),
(9, N'İbrahim', N'Aydın', N'Yapay Zeka ve Veri Mühendisliği', 2, '2005-10-18'),
(10, N'Mert', N'Yıldız', N'Bilgisayar Mühendisliği', 2, '2005-11-25');

INSERT INTO Dersler VALUES
(1, N'Algoritma I', 5, N'Güz'),
(2, N'Veritabanı Yönetim Sistemleri', 5, N'Güz'),
(3, N'Python Programlama', 4, N'Güz'),
(4, N'Olasılık ve İstatistik', 4, N'Güz'),
(5, N'Ayrık Matematik', 4, N'Güz'),
(6, N'Lineer Cebir', 4, N'Bahar'),
(7, N'Yapay Zeka', 5, N'Bahar'),
(8, N'Veri Yapıları', 5, N'Bahar'),
(9, N'Diferansiyel Denklemler', 4, N'Güz'),
(10, N'İngilizce', 2, N'Bahar');
INSERT INTO Notlar VALUES
(1, 250291020, 2, 75, 85),
(2, 2, 2, 60, 70),
(3, 3, 1, 80, 90),
(4, 4, 3, 45, 55),
(5, 5, 4, 70, 80),
(6, 6, 5, 85, 95),
(7, 7, 6, 40, 50),
(8, 8, 7, 65, 75),
(9, 9, 8, 90, 85),
(10, 10, 9, 55, 60);
 
SELECT * FROM Ogrenciler
WHERE Bolum = N'Yapay Zeka ve Veri Mühendisliği'
ORDER BY Soyad ASC;

SELECT * FROM Ogrenciler
WHERE Ad LIKE N'[İI]%';

SELECT Ogrenciler.Ad, Dersler.DersAdi, Notlar.Vize, Notlar.Final
FROM Notlar
JOIN Ogrenciler ON Notlar.OgrenciID = Ogrenciler.OgrenciID
JOIN Dersler ON Notlar.DersID = Dersler.DersID;


SELECT Dersler.DersAdi,
       AVG(Notlar.Vize * 0.4 + Notlar.Final * 0.6) AS Ortalama
FROM Dersler
LEFT JOIN Notlar ON Notlar.DersID = Dersler.DersID
GROUP BY Dersler.DersID, Dersler.DersAdi;

SELECT Ogrenciler.OgrenciID, Ogrenciler.Ad, Ogrenciler.Soyad,
       AVG(Notlar.Vize * 0.4 + Notlar.Final * 0.6) AS Ortalama
FROM Ogrenciler
JOIN Notlar ON Ogrenciler.OgrenciID = Notlar.OgrenciID
GROUP BY Ogrenciler.OgrenciID, Ogrenciler.Ad, Ogrenciler.Soyad
HAVING AVG(Notlar.Vize * 0.4 + Notlar.Final * 0.6) > 59;
