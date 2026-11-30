<?php
declare(strict_types=1);

class VaccinationController
{
    private VaccinationRepository $repository;

    public function __construct(VaccinationRepository $repository)
    {
        $this->repository = $repository;
    }

    private function sendJson(int $statusCode, mixed $data): void
    {
        http_response_code($statusCode);
        header('Content-Type: application/json; charset=utf-8');
        echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT);
        exit;
    }

    public function getCities(): void
    {
        $cities = $this->repository->findAllCities();
        $this->sendJson(200, $cities);
    }

    public function getCityById(int $id): void
    {
        $city = $this->repository->findCityById($id);
        if (!$city) {
            $this->sendJson(404, [
                'error' => 'Cidade não encontrada',
                'message' => "Nenhuma cidade localizada em Alagoas com o ID {$id}."
            ]);
        }
        $this->sendJson(200, $city);
    }

    public function getVaccinationPointsByCityId(int $cityId): void
    {
        $city = $this->repository->findCityById($cityId);
        if (!$city) {
            $this->sendJson(404, [
                'error' => 'Cidade não encontrada',
                'message' => "Não foi possível listar pontos de vacinação: cidade ID {$cityId} inexistente."
            ]);
        }
        $points = $this->repository->findPointsByCityId($cityId);
        $this->sendJson(200, $points);
    }
}
