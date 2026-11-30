<?php
declare(strict_types=1);

header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

require_once __DIR__ . '/config/Database.php';
require_once __DIR__ . '/repositories/VaccinationRepository.php';
require_once __DIR__ . '/controllers/VaccinationController.php';

try {
    $database = new Database();
    $db = $database->getConnection();
    $repository = new VaccinationRepository($db);
    $controller = new VaccinationController($repository);

    $method = $_SERVER['REQUEST_METHOD'];
    $uriPath = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH) ?? '/';

    // Remove prefixo até /api caso o projeto esteja em subpasta do Apache/XAMPP
    $route = preg_replace('#^.*/api#', '', $uriPath);
    $route = rtrim($route, '/');
    if ($route === '') {
        $route = '/';
    }

    if ($method !== 'GET') {
        http_response_code(405);
        header('Content-Type: application/json; charset=utf-8');
        echo json_encode(['error' => 'Método não permitido. Utilize GET.'], JSON_UNESCAPED_UNICODE);
        exit;
    }

    if ($route === '/cities') {
        $controller->getCities();
    } elseif (preg_match('#^/cities/(\d+)$#', $route, $matches)) {
        $controller->getCityById((int)$matches[1]);
    } elseif (preg_match('#^/vaccination-points/(\d+)$#', $route, $matches)) {
        $controller->getVaccinationPointsByCityId((int)$matches[1]);
    } else {
        http_response_code(404);
        header('Content-Type: application/json; charset=utf-8');
        echo json_encode([
            'error' => 'Endpoint não encontrado',
            'available_endpoints' => [
                'GET /api/cities',
                'GET /api/cities/{id}',
                'GET /api/vaccination-points/{cityId}'
            ]
        ], JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
    }
} catch (Throwable $e) {

    error_log(sprintf(
        "[API Error] %s in %s:%d\nStack trace:\n%s",
        $e->getMessage(),
        $e->getFile(),
        $e->getLine(),
        $e->getTraceAsString()
    ));

    http_response_code(500);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode([
        'error' => 'Erro interno no servidor.'
    ], JSON_UNESCAPED_UNICODE);
}
