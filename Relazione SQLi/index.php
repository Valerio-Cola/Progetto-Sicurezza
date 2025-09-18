<?php
$servername = "db";
$username = "testuser";
$password = "testpass";
$dbname = "testdb";

// Connessione al database
$mysql = new mysqli($servername, $username, $password, $dbname);
if ($mysql->connect_error) {
    die("Connessione fallita: " . $mysql->connect_error);
}

// Se sono stati inviati username e password dal form HTML, viene eseguita la query 
if (isset($_GET['username']) && isset($_GET['password'])) {
    $username = $_GET['username'];
    $password = $_GET['password'];

    // Query vulnerabile
    $sql = "SELECT * FROM users WHERE username = '$username' AND password = '$password'";

    // Esecuzione della query, il ciclo do-while permette di gestire piu set di risultati
    if ($mysql->multi_query($sql)) {
        do {
            if ($result = $mysql->store_result()) {
                if ($result->num_rows > 0) {
                    // Legge una riga di risultati come array associativo, le chiavi dell'array sono i nomi delle colonne
                    while ($row = $result->fetch_assoc()) {
                        echo "ID: " . $row["id"] . " - Username: " . $row["username"] . " - Email: " . $row["email"] . "<br>";
                    }
                // Se non ci sono righe le credenziali di login sono errate
                } else {
                    echo "Nessun utente trovato con quelle credenziali.";
                }
                $result->free();
            }
        // Finchè ci sono risultati dalla multi_query il ciclo continua
        } while ($mysql->more_results() && $mysql->next_result());
    } else {
        echo "Errore nella query: " . $mysql->error;
    }

// Altrimenti mostra il form HTML di login
} else {
    ?>
        <form method="GET" action="">
            Username: <input type="text" name="username" /><br>
            Password: <input type="text" name="password" /><br>
            <input type="submit" value="Login" />
        </form>
    <?php
}

$mysql->close();
?>
