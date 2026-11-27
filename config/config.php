<?php
session_start();
function envLoad($f){if(!file_exists($f))return;foreach(file($f,FILE_IGNORE_NEW_LINES|FILE_SKIP_EMPTY_LINES) as $l){$l=trim($l);if($l===''||$l[0]==='#'||!str_contains($l,'='))continue;[$k,$v]=explode('=',$l,2);$_ENV[trim($k)]=trim($v);}}
envLoad(__DIR__.'/../.env');
define('APP_URL',rtrim($_ENV['APP_URL']??'/MakeUpStore','/'));
try{$pdo=new PDO('mysql:host='.($_ENV['DB_HOST']??'127.0.0.1').';dbname='.($_ENV['DB_NAME']??'makeupstore').';charset=utf8mb4',$_ENV['DB_USER']??'root',$_ENV['DB_PASS']??'', [PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC]);}catch(PDOException $e){die('Erro no banco. Confira .env e importe database/schema.sql.');}
function e($v){return htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8');} function url($p=''){return APP_URL.'/'.ltrim($p,'/');} function money($v){return 'R$ '.number_format((float)$v,2,',','.');}
function logged(){return isset($_SESSION['user']);} function loginRequired(){if(!logged()){header('Location: '.url('login.php'));exit;}} function adminRequired(){loginRequired();if(($_SESSION['user']['tipo']??'')!=='admin'){http_response_code(403);exit('Acesso negado');}}
function token(){return $_SESSION['csrf']??=bin2hex(random_bytes(32));} function checkToken(){if($_SERVER['REQUEST_METHOD']==='POST'&&!hash_equals($_SESSION['csrf']??'',$_POST['csrf']??'')){http_response_code(403);exit('Solicitação inválida');}}
