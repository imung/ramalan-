<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Ramalan Sifat Golongan Darah</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f0f2f5; display: flex; justify-content: center; padding: 40px; }
        .card { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); width: 100%; max-width: 450px; }
        h2 { color: #1a73e8; text-align: center; }
        input, select, button { width: 100%; padding: 12px; margin: 10px 0; border: 1px solid #ddd; border-radius: 6px; box-sizing: border-box; }
        button { background: #1a73e8; color: white; border: none; font-weight: bold; cursor: pointer; transition: 0.3s; }
        button:hover { background: #1557b0; }
        .result { background: #e8f0fe; padding: 15px; border-radius: 8px; border-left: 5px solid #1a73e8; margin-top: 20px; }
        .btn-pdf { background: #dc3545; margin-top: 10px; }
    </style>
</head>
<body>
<div class="card">
    <h2>Prediksi Sifat 2025</h2>
    <form method="POST">
        <input type="text" name="nama" placeholder="Nama Anda" required>
        <input type="date" name="tgl_lahir" required>
        <select name="gol_darah" required>
            <option value="">Pilih Golongan Darah</option>
            <option value="A">A</option>
            <option value="B">B</option>
            <option value="AB">AB</option>
            <option value="O">O</option>
        </select>
        <button type="submit" name="proses">Ramal Sekarang</button>
    </form>

    <?php
    if (isset($_POST['proses'])) {
        include 'config.php';
        $nama = htmlspecialchars($_POST['nama']);
        $gol = $_POST['gol_darah'];
        
        $res = $conn->query("SELECT * FROM data_sifat WHERE golongan_darah = '$gol'");
        if ($data = $res->fetch_assoc()) {
            echo "<div class='result'>
                    <p><strong>Halo $nama!</strong></p>
                    <p>Sifat Anda: {$data['kelebihan']}</p>
                    <p>Kelemahan: {$data['kekurangan']}</p>
                    <form action='cetak.php' method='POST'>
                        <input type='hidden' name='nama' value='$nama'>
                        <input type='hidden' name='gol' value='$gol'>
                        <input type='hidden' name='plus' value='{$data['kelebihan']}'>
                        <input type='hidden' name='minus' value='{$data['kekurangan']}'>
                        <button type='submit' class='btn-pdf'>Cetak PDF</button>
                    </form>
                  </div>";
        }
    }
    ?>
</div>
</body>
</html>
