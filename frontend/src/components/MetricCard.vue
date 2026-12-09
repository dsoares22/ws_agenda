<template>
  <article class="metric-card">
    <div class="metric-top">
      <span class="metric-icon">{{ icon }}</span
      ><span class="metric-arrow">↗</span>
    </div>
    <strong>{{ value }}</strong
    ><span class="metric-label">{{ label }}</span
    ><small>{{ caption }}</small>
  </article>
</template>

<script setup>
defineProps({
  icon: String,
  value: [Number, String],
  label: String,
  caption: String,
});
</script>

<style scoped>
.metric-card {
  display: flex;
  flex-direction: column;
  min-height: 194px;
  background: #fffefa;
  padding: 21px;
  border: 1px solid #eee7de;
  border-radius: 16px;
  box-shadow: 0 10px 28px #47301b08;
  transition: transform 0.2s;
}
.metric-card:hover {
  transform: translateY(-4px);
}
.metric-top {
  display: flex;
  justify-content: space-between;
}
.metric-icon {
  display: grid;
  place-items: center;
  width: 36px;
  height: 36px;
  border-radius: 10px;
  background: #f7ebd3;
  color: #a3762d;
  font-size: 22px;
}
.metric-arrow {
  color: #c6b8a5;
}
.metric-card strong {
  font:
    800 38px Manrope,
    sans-serif;
  color: #432b1d;
  margin-top: 18px;
  line-height: 1.2;
}
.metric-label {
  font-weight: 800;
  font-size: 13px;
  margin-top: 3px;
}
.metric-card small {
  color: #a69b8f;
  margin-top: 4px;
}
@media (max-width: 550px) {
  .metric-card {
    padding: 16px;
  }
}
</style>
