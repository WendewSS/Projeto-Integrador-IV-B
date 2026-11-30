const API_BASE = '../api';

let map;
let markersLayer;
let activeFocusMarker = null;
let currentCity = null;
let currentPoints = [];
let activeRequestId = 0;

document.addEventListener('DOMContentLoaded', () => {
  initMap();
  loadCities();

  const citySelect = document.getElementById('citySelect');
  if (citySelect) {
    citySelect.addEventListener('change', (e) => {
      const cityId = e.target.value;
      if (cityId) {
        loadCityData(cityId);
      } else {
        resetView();
      }
    });
  }

  const searchInput = document.getElementById('searchInput');
  if (searchInput) {
    searchInput.addEventListener('input', applyFilters);
  }

  const vaccineFilter = document.getElementById('vaccineFilter');
  if (vaccineFilter) {
    vaccineFilter.addEventListener('change', applyFilters);
  }
});

function resetView() {
  activeRequestId++;
  currentCity = null;
  currentPoints = [];
  activeFocusMarker = null;

  const detailsBox = document.getElementById('cityDetailsBox');
  if (detailsBox) detailsBox.classList.add('d-none');

  const searchInput = document.getElementById('searchInput');
  if (searchInput) searchInput.value = '';

  const vaccineFilter = document.getElementById('vaccineFilter');
  if (vaccineFilter) {
    vaccineFilter.textContent = '';
    const allOpt = document.createElement('option');
    allOpt.value = '';
    allOpt.textContent = 'Todas as vacinas';
    vaccineFilter.appendChild(allOpt);
  }

  const countBadge = document.getElementById('pointsCount');
  if (countBadge) countBadge.textContent = '0 locais';

  renderMessageCard(
    'pointsContainer',
    'alert-secondary text-center',
    'Selecione uma cidade acima para visualizar os pontos de vacinação.'
  );

  if (markersLayer) {
    markersLayer.clearLayers();
  }
  if (map) {
    map.setView([-9.6658, -35.735], 12);
  }
}

function renderMessageCard(containerId, alertClasses, messageText) {
  const container = document.getElementById(containerId);
  if (!container) return;
  container.textContent = '';

  const col = document.createElement('div');
  col.className = 'col-12';

  const alert = document.createElement('div');
  alert.className = `alert ${alertClasses} mb-0`;
  alert.textContent = messageText;

  col.appendChild(alert);
  container.appendChild(col);
}

async function loadCities() {
  const select = document.getElementById('citySelect');
  if (!select) return;

  try {
    const response = await fetch(`${API_BASE}/cities`);
    if (!response.ok) {
      throw new Error(`Erro HTTP: ${response.status}`);
    }

    const cities = await response.json();
    if (!Array.isArray(cities)) {
      throw new Error('Formato de resposta inesperado para cidades.');
    }

    select.textContent = '';

    const defaultOption = document.createElement('option');
    defaultOption.value = '';
    defaultOption.textContent = '-- Escolha uma cidade --';
    select.appendChild(defaultOption);

    cities.forEach((city) => {
      const opt = document.createElement('option');
      opt.value = city.id;
      opt.textContent = `${city.name} (${city.state})`;
      select.appendChild(opt);
    });
  } catch (err) {
    select.textContent = '';
    const errorOption = document.createElement('option');
    errorOption.value = '';
    errorOption.textContent = 'Erro ao carregar cidades da API';
    select.appendChild(errorOption);
  }
}

async function loadCityData(cityId) {
  const requestId = ++activeRequestId;
  const countBadge = document.getElementById('pointsCount');
  const box = document.getElementById('cityDetailsBox');

  if (countBadge) countBadge.textContent = 'Carregando...';
  renderMessageCard(
    'pointsContainer',
    'alert-info text-center',
    'Buscando informações da cidade e pontos de vacinação...'
  );

  try {
    const [cityRes, pointsRes] = await Promise.all([
      fetch(`${API_BASE}/cities/${cityId}`),
      fetch(`${API_BASE}/vaccination-points/${cityId}`)
    ]);

    if (requestId !== activeRequestId) return;

    if (!cityRes.ok) {
      throw new Error(`Erro HTTP cidade: ${cityRes.status}`);
    }
    if (!pointsRes.ok) {
      throw new Error(`Erro HTTP pontos: ${pointsRes.status}`);
    }

    const city = await cityRes.json();
    const points = await pointsRes.json();

    if (requestId !== activeRequestId) return;
    if (!Array.isArray(points)) {
      throw new Error('Formato de resposta inesperado para pontos de vacinação.');
    }

    currentCity = city;
    currentPoints = points;

    const searchInput = document.getElementById('searchInput');
    if (searchInput) searchInput.value = '';

    const titleEl = document.getElementById('cityTitle');
    const regionEl = document.getElementById('cityRegion');
    if (titleEl) titleEl.textContent = `${city.name} - ${city.state}`;
    if (regionEl) regionEl.textContent = city.region;
    if (box) box.classList.remove('d-none');

    populateVaccineFilter(currentPoints);
    applyFilters();
  } catch (err) {
    if (requestId !== activeRequestId) return;
    if (box) box.classList.add('d-none');
    if (countBadge) countBadge.textContent = '0 locais';
    renderMessageCard(
      'pointsContainer',
      'alert-danger',
      'Erro ao consultar pontos de vacinação.'
    );
  }
}

function populateVaccineFilter(points) {
  const filterSelect = document.getElementById('vaccineFilter');
  if (!filterSelect) return;

  const vaccinesSet = new Set();
  points.forEach((p) => {
    if (Array.isArray(p.vaccines)) {
      p.vaccines.forEach((v) => vaccinesSet.add(v));
    }
  });

  const sortedVaccines = Array.from(vaccinesSet).sort((a, b) => a.localeCompare(b, 'pt-BR'));

  filterSelect.textContent = '';

  const allOpt = document.createElement('option');
  allOpt.value = '';
  allOpt.textContent = 'Todas as vacinas';
  filterSelect.appendChild(allOpt);

  sortedVaccines.forEach((vaccine) => {
    const opt = document.createElement('option');
    opt.value = vaccine;
    opt.textContent = vaccine;
    filterSelect.appendChild(opt);
  });
}

function applyFilters() {
  const container = document.getElementById('pointsContainer');
  const countBadge = document.getElementById('pointsCount');
  if (!container) return;

  const requestId = activeRequestId;
  const searchTerm = (document.getElementById('searchInput')?.value || '').trim().toLowerCase();
  const selectedVaccine = document.getElementById('vaccineFilter')?.value || '';

  const filtered = currentPoints.filter((point) => {
    const matchesText =
      !searchTerm ||
      String(point.name || '').toLowerCase().includes(searchTerm) ||
      String(point.address || '').toLowerCase().includes(searchTerm);

    const matchesVaccine =
      !selectedVaccine ||
      (Array.isArray(point.vaccines) && point.vaccines.includes(selectedVaccine));

    return matchesText && matchesVaccine;
  });

  if (countBadge) {
    countBadge.textContent = `${filtered.length} ${filtered.length === 1 ? 'local' : 'locais'}`;
  }

  if (filtered.length === 0) {
    const msg =
      currentPoints.length === 0
        ? 'Nenhum ponto de vacinação cadastrado para esta cidade.'
        : 'Nenhum ponto encontrado com os filtros aplicados.';
    renderMessageCard('pointsContainer', 'alert-warning', msg);
    updateMapWithPoints(currentCity, [], requestId);
    return;
  }

  container.textContent = '';
  filtered.forEach((point) => {
    container.appendChild(createPointCard(point));
  });

  updateMapWithPoints(currentCity, filtered, requestId);
}

function createPointCard(point) {
  const col = document.createElement('div');
  col.className = 'col-md-6 col-lg-4';

  const card = document.createElement('div');
  card.className = 'card h-100 border-0 shadow-sm point-card';
  card.style.cursor = 'pointer';

  const cardBody = document.createElement('div');
  cardBody.className = 'card-body d-flex flex-column';

  const title = document.createElement('h5');
  title.className = 'card-title text-primary fw-bold mb-2';
  title.textContent = point.name;

  const addressP = document.createElement('p');
  addressP.className = 'card-text small text-muted mb-2';
  const mapIcon = document.createElement('i');
  mapIcon.className = 'bi bi-pin-map me-1';
  addressP.appendChild(mapIcon);
  addressP.appendChild(document.createTextNode(point.address));

  const hoursP = document.createElement('p');
  hoursP.className = 'card-text small mb-3';
  const clockIcon = document.createElement('i');
  clockIcon.className = 'bi bi-clock me-1';
  const hoursLabel = document.createElement('strong');
  hoursLabel.textContent = 'Horário: ';
  hoursP.appendChild(clockIcon);
  hoursP.appendChild(hoursLabel);
  hoursP.appendChild(document.createTextNode(point.opening_hours));

  const vaccinesWrapper = document.createElement('div');
  vaccinesWrapper.className = 'mt-auto';

  const vaccinesLabel = document.createElement('span');
  vaccinesLabel.className = 'd-block small fw-semibold mb-1';
  vaccinesLabel.textContent = 'Vacinas disponíveis:';
  vaccinesWrapper.appendChild(vaccinesLabel);

  const vaccinesList = Array.isArray(point.vaccines) ? point.vaccines : [];
  vaccinesList.forEach((vaccine) => {
    const badge = document.createElement('span');
    badge.className = 'badge bg-success-subtle text-success border border-success-subtle me-1 mb-1';
    badge.textContent = vaccine;
    vaccinesWrapper.appendChild(badge);
  });

  const mapHint = document.createElement('div');
  mapHint.className = 'small text-primary mt-2 fw-medium';
  const pinSmall = document.createElement('i');
  pinSmall.className = 'bi bi-crosshair me-1';
  mapHint.appendChild(pinSmall);
  mapHint.appendChild(document.createTextNode('Localizar no mapa'));

  card.addEventListener('click', () => {
    focusPointOnMap(point);
  });

  cardBody.appendChild(title);
  cardBody.appendChild(addressP);
  cardBody.appendChild(hoursP);
  cardBody.appendChild(vaccinesWrapper);
  cardBody.appendChild(mapHint);
  card.appendChild(cardBody);
  col.appendChild(card);

  return col;
}

function initMap() {
  const mapEl = document.getElementById('map');
  if (!mapEl || typeof L === 'undefined' || map) return;

  map = L.map('map').setView([-9.6658, -35.735], 12);

  L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
    attribution: '&copy; OpenStreetMap contributors'
  }).addTo(map);

  markersLayer = L.layerGroup().addTo(map);
}

function hasValidCoords(item) {
  if (!item) return false;
  const lat = Number(item.lat);
  const lng = Number(item.lng);
  return (
    item.lat !== null &&
    item.lat !== undefined &&
    item.lng !== null &&
    item.lng !== undefined &&
    Number.isFinite(lat) &&
    Number.isFinite(lng)
  );
}

function resolvePointCoords(point) {
  if (hasValidCoords(point)) {
    return { lat: Number(point.lat), lng: Number(point.lng) };
  }
  return null;
}

function createPopupContent(point) {
  const wrapper = document.createElement('div');

  const title = document.createElement('strong');
  title.textContent = point.name;

  const addr = document.createElement('div');
  addr.className = 'small text-muted mt-1';
  addr.textContent = point.address;

  const hours = document.createElement('div');
  hours.className = 'small mt-1';
  hours.textContent = point.opening_hours;

  wrapper.appendChild(title);
  wrapper.appendChild(addr);
  wrapper.appendChild(hours);
  return wrapper;
}

function updateMapWithPoints(city, points, requestId) {
  initMap();
  if (!map || !markersLayer) return;
  if (requestId !== activeRequestId) return;

  markersLayer.clearLayers();
  activeFocusMarker = null;

  if (hasValidCoords(city)) {
    map.setView([Number(city.lat), Number(city.lng)], 12);
  } else {
    map.setView([-9.6658, -35.735], 12);
  }

  const bounds = [];

  for (const point of points) {
    const coords = resolvePointCoords(point);
    if (coords) {
      const marker = L.marker([coords.lat, coords.lng]);
      marker.bindPopup(createPopupContent(point));
      marker.addTo(markersLayer);
      bounds.push([coords.lat, coords.lng]);
    }
  }

  if (bounds.length > 1) {
    map.fitBounds(bounds, { padding: [30, 30] });
  } else if (bounds.length === 1) {
    map.setView(bounds[0], 14);
  }
}

function focusPointOnMap(point) {
  initMap();
  if (!map || !markersLayer) return;

  const coords = resolvePointCoords(point);
  if (!coords) return;

  const mapEl = document.getElementById('map');
  if (mapEl) {
    mapEl.scrollIntoView({ behavior: 'smooth', block: 'center' });
  }

  if (activeFocusMarker) {
    markersLayer.removeLayer(activeFocusMarker);
    activeFocusMarker = null;
  }

  map.setView([coords.lat, coords.lng], 15);
  const popupMarker = L.marker([coords.lat, coords.lng]);
  popupMarker.bindPopup(createPopupContent(point));
  popupMarker.addTo(markersLayer);
  popupMarker.openPopup();
  activeFocusMarker = popupMarker;
}