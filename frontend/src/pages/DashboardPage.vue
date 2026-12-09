<template>
  <div class="dashboard">
    <div class="intro">
      <div>
        <p class="page-kicker">PAINEL DE CONTROLE</p>
        <h1 class="page-title">Visão geral</h1>
        <p class="page-subtitle">
          Acompanhe os atendimentos da equipe e visualize os indicadores de
          desempenho.
        </p>
      </div>
      <span class="today">◷ {{ hoje }}</span>
    </div>
    <DashboardHero />
    <div class="section-heading">
      <div>
        <p class="page-kicker">EM NÚMEROS</p>
        <h2>Resumo dos atendimentos</h2>
      </div>
      <RouterLink to="/atendimentos">Ver todos <span>↗</span></RouterLink>
    </div>
    <div v-if="carregando" class="state" role="status">
      Carregando indicadores...
    </div>
    <div v-else-if="erro" class="state error" role="alert">
      {{ erro }}
      <button type="button" @click="carregar">Tentar novamente</button>
    </div>
    <div v-else class="metric-grid">
      <MetricCard
        v-for="item in indicadores"
        :key="item.label"
        v-bind="item"
      />
    </div>
    <div class="bottom-strip">
      <div class="strip-icon">✦</div>
      <div>
        <strong>Precisa registrar um atendimento?</strong
        ><span>Adicione os dados do cliente e o responsável pela visita.</span>
      </div>
      <RouterLink to="/atendimentos/novo">Criar agendamento →</RouterLink>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from "vue";
import { RouterLink } from "vue-router";
import { atendimentos } from "../services/api";
import DashboardHero from "../components/DashboardHero.vue";
import MetricCard from "../components/MetricCard.vue";
const dados = ref({
  total_hoje: 0,
  total_semana: 0,
  total_corretora: 0,
  total_colaboradora: 0,
});
const carregando = ref(true);
const erro = ref("");
import { useAuthStore } from "../stores/authStore";
const auth = useAuthStore();
const dataAtual = new Date();
const hoje = new Intl.DateTimeFormat("pt-BR", {
  day: "numeric",
  month: "long",
  year: "numeric",
}).format(dataAtual);
const indicadores = computed(() => [
  {
    icon: "◷",
    value: dados.value.total_hoje,
    label: "Atendimentos hoje",
    caption: "Programados para hoje",
  },
  {
    icon: "▦",
    value: dados.value.total_semana,
    label: "Esta semana",
    caption: "Na agenda desta semana",
  },
  {
    icon: "◇",
    value: dados.value.total_corretora,
    label: "Corretora",
    caption: "Atendimentos no mês",
  },
  {
    icon: "✧",
    value: dados.value.total_colaboradora,
    label: "Colaboradora",
    caption: "Atendimentos no mês",
  },
]);
async function carregar() {
  carregando.value = true;
  erro.value = "";
  try {
    dados.value = (await atendimentos.dashboard()).data;
  } catch {
    erro.value = "Não foi possível carregar os indicadores.";
  } finally {
    carregando.value = false;
  }
}
onMounted(carregar);
</script>

<style scoped>
.dashboard a,
.dashboard a:hover,
.dashboard a:focus-visible {
  text-decoration: none;
}
.intro {
  display: flex;
  justify-content: space-between;
  align-items: end;
  margin-bottom: 30px;
  gap: 20px;
}
.today {
  border: 1px solid #e9dfd0;
  background: #fffdf9;
  color: #826f5b;
  border-radius: 25px;
  padding: 10px 17px;
  text-transform: capitalize;
  font-size: 13px;
  white-space: nowrap;
}
.section-heading {
  display: flex;
  align-items: end;
  justify-content: space-between;
  margin: 40px 0 19px;
}
.section-heading h2 {
  font:
    800 21px Manrope,
    sans-serif;
  letter-spacing: -0.04em;
  margin: 0;
}
.section-heading a {
  text-decoration: none;
  color: #9d742b;
  font-weight: 800;
  font-size: 13px;
}
.metric-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
}
.bottom-strip {
  display: flex;
  align-items: center;
  gap: 15px;
  margin-top: 25px;
  padding: 19px 22px;
  background: #eee7db;
  border-radius: 14px;
}
.strip-icon {
  width: 42px;
  height: 42px;
  background: #fff9ed;
  color: #ad8137;
  border-radius: 11px;
  display: grid;
  place-items: center;
  font-size: 22px;
}
.bottom-strip div:nth-child(2) {
  display: flex;
  flex-direction: column;
  flex: 1;
}
.bottom-strip strong {
  font-size: 13px;
}
.bottom-strip span {
  font-size: 12px;
  color: #887b6d;
}
.bottom-strip a {
  text-decoration: none;
  color: #815b24;
  font-weight: 800;
  font-size: 12px;
}
.state {
  padding: 35px;
  background: #fffefa;
  border-radius: 14px;
  text-align: center;
}
.error {
  color: #a54335;
}
.error button {
  display: block;
  margin: 10px auto 0;
  border: 0;
  background: none;
  color: #a54335;
  text-decoration: underline;
}
@media (max-width: 850px) {
  .metric-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}
@media (max-width: 550px) {
  .intro {
    align-items: start;
    flex-direction: column;
  }
  .metric-grid {
    gap: 10px;
  }
  .bottom-strip {
    flex-wrap: wrap;
  }
  .bottom-strip a {
    margin-left: 57px;
  }
}
</style>
