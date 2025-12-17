<?php
if (!isset($_POST['nama'])) { header("Location: index.php"); exit; }
$nama = $_POST['nama'];
$gol = $_POST['gol'];
$plus = $_POST['plus'];
$minus = $_POST['minus'];
?>
<!DOCTYPE html>
<html>
<head>
    <title>Cetak Hasil Ramalan</title>
    <style>
        body { font-family: sans-serif; padding: 50px; text-align: center; }
        .box { border: 2px solid #000; padding: 20px; }
    </style>
</head>
<body onload="window.print()">
    <div class="box">
        <h1>HASIL PREDIKSI SIFAT 2025</h1>
        <hr>
        <p>Nama: <strong><?php echo $nama; ?></strong></p>
        <p>Golongan Darah: <strong><?php echo $gol; ?></strong></p>
        <h3>Kelebihan:</h3>
        <p><?php echo $plus; ?></p>
        <h3>Kekurangan:</h3>
        <p><?php echo $minus; ?></p>
    </div>
</body>
</html>
