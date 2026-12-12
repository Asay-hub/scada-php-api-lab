<script setup>
import { onBeforeUnmount, onMounted, ref, watch } from 'vue';

const API_URL = 'http://localhost:3000/api';

const categories = ref([]);
const devices = ref([]);
const selectedCategory = ref('');
const protocol = ref('');
const search = ref('');
const loading = ref(false);
const error = ref('');

let debounceTimer = null;

async function fetchCategories() {
  try {
    const res = await fetch(`${API_URL}/categories`);
    if (!res.ok) throw new Error(`Помилка завантаження категорій (${res.status})`);
    categories.value = await res.json();
  } catch (err) {
    error.value = err.message || 'Не вдалося завантажити категорії';
  }
}

async function fetchDevices() {
  loading.value = true;
  error.value = '';

  try {
    const params = new URLSearchParams();
    if (selectedCategory.value) params.set('category', selectedCategory.value);
    if (protocol.value.trim()) params.set('protocol', protocol.value.trim());
    if (search.value.trim()) params.set('q', search.value.trim());

    const query = params.toString();
    const url = query ? `${API_URL}/devices?${query}` : `${API_URL}/devices`;

    const res = await fetch(url);
    if (!res.ok) throw new Error(`Помилка сервера (${res.status})`);
    devices.value = await res.json();
  } catch (err) {
    error.value = err.message || 'Не вдалося отримати список пристроїв';
    devices.value = [];
  } finally {
    loading.value = false;
  }
}

function resetFilters() {
  selectedCategory.value = '';
  protocol.value = '';
  search.value = '';
}

watch([selectedCategory, protocol, search], ([newCategory], [oldCategory]) => {
  clearTimeout(debounceTimer);
  if (newCategory !== oldCategory) {
    fetchDevices();
  } else {
    debounceTimer = setTimeout(fetchDevices, 300);
  }
});

onMounted(async () => {
  await Promise.all([fetchCategories(), fetchDevices()]);
});

onBeforeUnmount(() => {
  clearTimeout(debounceTimer);
});
</script>

<template>
  <main class="container">
    <h1>Реєстр обладнання SCADA (NestJS + Vue 3)</h1>

    <section class="filters">
      <select v-model="selectedCategory" aria-label="Категорія">
        <option value="">Усі категорії</option>
        <option v-for="cat in categories" :key="cat.id" :value="cat.code">
          {{ cat.title }} ({{ cat.code }})
        </option>
      </select>

      <input
        v-model="protocol"
        type="text"
        placeholder="Протокол (Modbus, 4-20mA...)"
      />

      <input
        v-model="search"
        type="text"
        placeholder="Пошук (назва, одиниці...)"
      />

      <button type="button" @click="resetFilters">Скинути</button>
    </section>

    <p v-if="!loading && !error" class="meta">
      Знайдено пристроїв: <strong>{{ devices.length }}</strong>
    </p>

    <p v-if="loading" class="status">Завантаження даних...</p>
    <p v-else-if="error" class="error">{{ error }}</p>
    <p v-else-if="devices.length === 0" class="status">
      За заданими фільтрами пристроїв не знайдено.
    </p>

    <table v-else class="table">
      <thead>
        <tr>
          <th>ID</th>
          <th>Назва пристрою</th>
          <th>Категорія</th>
          <th>Протокол</th>
          <th>Одиниці</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="device in devices" :key="device.id">
          <td>#{{ device.id }}</td>
          <td>{{ device.name }}</td>
          <td>
            {{
              device.category
                ? `${device.category.title} (${device.category.code})`
                : '—'
            }}
          </td>
          <td>{{ device.protocol }}</td>
          <td>{{ device.unit }}</td>
        </tr>
      </tbody>
    </table>
  </main>
</template>

<style scoped>
.container {
  max-width: 960px;
  margin: 2.5rem auto;
  padding: 1.75rem 2rem;
  background: #ffffff;
  border-radius: 12px;
  box-shadow: 0 2px 12px rgba(15, 23, 42, 0.08);
}

h1 {
  margin: 0 0 1.5rem;
  font-size: 1.75rem;
  line-height: 1.3;
  font-weight: 700;
  color: #0f172a;
}

.filters {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  margin-bottom: 1rem;
}

.filters select,
.filters input,
.filters button {
  padding: 0.55rem 0.85rem;
  font-size: 0.95rem;
  border: 1px solid #cbd5e1;
  border-radius: 8px;
  background: #ffffff;
  color: #1e293b;
}

.filters select {
  min-width: 180px;
}

.filters input {
  flex: 1 1 220px;
}

.filters button {
  background: #f1f5f9;
  font-weight: 500;
  cursor: pointer;
}

.filters button:hover {
  background: #e2e8f0;
}

.meta {
  margin: 0 0 0.75rem;
  font-size: 0.9rem;
  color: #64748b;
}

.status {
  margin: 1rem 0 0;
  color: #475569;
}

.table {
  width: 100%;
  border-collapse: collapse;
  font-size: 0.95rem;
}

.table th,
.table td {
  border: 1px solid #e2e8f0;
  padding: 0.7rem 0.9rem;
  text-align: left;
}

.table th {
  background: #f8fafc;
  font-weight: 600;
  color: #334155;
}

.table tbody tr:hover {
  background: #f8fafc;
}

.error {
  color: #b91c1c;
  font-weight: 500;
}
</style>