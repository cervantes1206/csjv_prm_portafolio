<?php
declare(strict_types=1);

/**
 * Ejecuta: php database/seed_superadmin.php
 * Requiere: PHP CLI + acceso DB (usa variables de entorno)
 */

$DB_HOST = getenv('DB_HOST') ?: '127.0.0.1';
$DB_NAME = getenv('DB_NAME') ?: 'prm_portafolio';
$DB_USER = getenv('DB_USER') ?: 'root';
$DB_PASS = getenv('DB_PASS') ?: '';

$email = 'superadmin@prm.local';
$plain = 'PRM#2026!ChangeMe';

$pdo = new PDO(
  "mysql:host={$DB_HOST};dbname={$DB_NAME};charset=utf8mb4",
  $DB_USER,
  $DB_PASS,
  [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]
);

$stmt = $pdo->prepare("SELECT id FROM users WHERE email = :email LIMIT 1");
$stmt->execute(['email' => $email]);
$exists = $stmt->fetchColumn();

if ($exists) {
  echo "SuperAdmin ya existe (email: {$email}).\n";
  exit(0);
}

$hash = password_hash($plain, PASSWORD_DEFAULT);

$insert = $pdo->prepare("
  INSERT INTO users (documento, nombre_completo, rol, sede, grado, grupo, email, password_hash, estado)
  VALUES (:documento, :nombre, 'superadmin', NULL, NULL, NULL, :email, :hash, 'activo')
");

$insert->execute([
  'documento' => 'SA-0001',
  'nombre'    => 'Super Administrador',
  'email'     => $email,
  'hash'      => $hash,
]);

echo "✅ SuperAdmin creado.\nEmail: {$email}\nPassword: {$plain}\n(¡Cámbiala en producción!)\n";
