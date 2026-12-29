<?php
$host="localhost";
$dbname="espace_membre";
$username="root";
$password="root_secret_123";

try{
    $pdo=new PDO(
        "mysql:host=$host;dbname=$dbname;charset=utf8mb4",$username,$password);
        $pdo->setAttribute(PDO::ATTR_ERRMODE,PDO::ERRMODE_EXCEPTION);
}catch(PDOException $e){
    die("Erreur : ". $e->getMessage());
}