<script setup>
import { onMounted, ref, watch } from 'vue';

const API_BASE = 'http://localhost:3000/api';

const categories = ref([]);
const devices = ref([]);
const selectedCategory = ref('');
const protocolFilter = ref('');
const searchQuery = ref('');
const loading = ref(false);
const error = ref('');

async function loadCategories() {
  const res = await fetch(`${API_BASE}/categories`);
  if (!res.ok) throw new Error(`Помилка категорій: HTTP ${res.status}`);
  categories.value = await res.json();
}

async function loadDevices() {
  loading.value = true;
  error.value = '';
  try {
    const params = new URLSearchParams();
    if (selectedCategory.value) params.set('category', selectedCategory.value);
    if (protocolFilter.value.trim()) params.set('protocol', protocolFilter.value.trim());
    if (searchQuery.value.trim()) params.set('q', searchQuery.value.trim());

    const qs = params.toString();
    const url = qs ? `${API_BASE}/devices?${qs}` : `${API_BASE}/devices`;
    const res = await fetch(url);
    if (!res.ok) throw new Error(`Помилка завантаження пристроїв: HTTP ${res.status}`);
    devices.value = await res.json();
  } catch (e) {
    error.value = e instanceof Error ? e.message : 'Не вдалося звернутися до API';
  } finally {
    loading.value = false;
  }
}

function resetFilters() {
  selectedCategory.value = '';
  protocolFilter.value = '';
  searchQuery.value = '';
}

let timer;
watch([selectedCategory, protocolFilter, searchQuery], () => {
  clearTimeout(timer);
  timer = setTimeout(loadDevices, 200);
});

onMounted(async () => {
  try {
    await loadCategories();
    await loadDevices();
  } catch (e) {
    error.value = e instanceof Error ? e.message : 'Помилка ініціалізації';
  }
});
</script>

<template>
  <main class="container">
    <h1>Реєстр обладнання SCADA (NestJS + Vue 3)</h1>

    <section class="filters">
      <select v-model="selectedCategory">
        <option value="">Усі категорії</option>
        <option v-for="cat in categories" :key="cat.id" :value="cat.code">
          {{ cat.title }} ({{ cat.code }})
        </option>
      </select>

      <input
        v-model="protocolFilter"
        type="text"
        placeholder="Фільтр за протоколом (Modbus, 4-20mA...)"
      />

      <input
        v-model="searchQuery"
        type="text"
        placeholder="Пошук за назвою або одиницями..."
      />

      <button type="button" @click="resetFilters">Скинути</button>
    </section>

    <p v-if="error" class="error">{{ error }}</p>
    <p v-else-if="loading">Завантаження...</p>
    <p v-else-if="devices.length === 0">За обраними фільтрами пристроїв не знайдено.</p>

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
        <tr v-for="d in devices" :key="d.id">
          <td>#{{ d.id }}</td>
          <td>{{ d.name }}</td>
          <td>{{ d.category?.title }} ({{ d.category?.code }})</td>
          <td>{{ d.protocol }}</td>
          <td>{{ d.unit || '—' }}</td>
        </tr>
      </tbody>
    </table>
  </main>
</template>

<style scoped>
.container {
  max-width: 920px;
  margin: 2rem auto;
  padding: 0 1rem;
  font-family: system-ui, sans-serif;
}
.filters {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
  margin-bottom: 1.25rem;
}
.filters select,
.filters input,
.filters button {
  padding: 0.5rem 0.75rem;
  font-size: 0.95rem;
}
.filters input {
  flex: 1 1 200px;
}
.table {
  width: 100%;
  border-collapse: collapse;
}
.table th,
.table td {
  border: 1px solid #d1d5db;
  padding: 0.6rem 0.75rem;
  text-align: left;
}
.table th {
  background: #f3f4f6;
}
.error {
  color: #b91c1c;
}
</style>