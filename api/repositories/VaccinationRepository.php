<?php
declare(strict_types=1);

class VaccinationRepository
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function findAllCities(): array
    {
        $stmt = $this->db->query('SELECT id, name, state, region, lat, lng FROM cities ORDER BY name ASC');
        $rows = $stmt->fetchAll();

        foreach ($rows as &$row) {
            $row['lat'] = $row['lat'] !== null ? (float) $row['lat'] : null;
            $row['lng'] = $row['lng'] !== null ? (float) $row['lng'] : null;
        }

        return $rows;
    }

    public function findCityById(int $id): ?array
    {
        $stmt = $this->db->prepare('SELECT id, name, state, region, lat, lng FROM cities WHERE id = :id');
        $stmt->execute([':id' => $id]);
        $city = $stmt->fetch();

        if (!$city) {
            return null;
        }

        $city['lat'] = $city['lat'] !== null ? (float) $city['lat'] : null;
        $city['lng'] = $city['lng'] !== null ? (float) $city['lng'] : null;

        return $city;
    }

    public function findPointsByCityId(int $cityId): array
    {
        $stmt = $this->db->prepare(
            'SELECT id, city_id, name, address, opening_hours, vaccines, lat, lng
             FROM vaccination_points
             WHERE city_id = :city_id
             ORDER BY name ASC'
        );
        $stmt->execute([':city_id' => $cityId]);
        $rows = $stmt->fetchAll();

        foreach ($rows as &$row) {
            $decoded = json_decode($row['vaccines'], true);
            $row['vaccines'] = is_array($decoded) ? $decoded : [];
            $row['lat'] = $row['lat'] !== null ? (float) $row['lat'] : null;
            $row['lng'] = $row['lng'] !== null ? (float) $row['lng'] : null;
        }

        return $rows;
    }
}