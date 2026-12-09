<template>
  <div class="appointments">
    <div class="top">
      <div>
        <p class="page-kicker">AGENDA DA WS</p>
        <h1 class="page-title">Atendimentos</h1>
        <p class="page-subtitle">
          Visualize e gerencie todos os seus compromissos.
        </p>
      </div>
      <RouterLink to="/atendimentos/novo" class="btn btn-primary"
        >＋ Novo atendimento</RouterLink
      >
    </div>
    <div class="toolbar">
      <div class="search">
        <span>⌕</span
        ><input
          v-model="busca"
          type="search"
          placeholder="Buscar por cliente ou responsável..."
          aria-label="Buscar atendimentos"
        />
      </div>
      <select v-model="filtro" aria-label="Filtrar por status">
        <option value="">Todos os status</option>
        <option>Agendado</option>
        <option>Concluído</option>
        <option>Cancelado</option></select
      ><span class="count"
        >{{ filtrados.length }}
        {{ filtrados.length === 1 ? "atendimento" : "atendimentos" }}</span
      >
    </div>
    <div v-if="carregando" class="feedback" role="status">
      Carregando atendimentos...
    </div>
    <div v-else-if="erro" class="feedback error" role="alert">
      {{ erro }} <button @click="carregar">Tentar novamente</button>
    </div>
    <div v-else-if="filtrados.length === 0" class="feedback">
      <span class="empty-icon">▦</span
      ><strong>Nenhum atendimento encontrado</strong>
      <p>
        {{
          lista.length
            ? "Tente mudar os filtros de busca."
            : "Comece cadastrando o primeiro atendimento."
        }}
      </p>
      <RouterLink v-if="!lista.length" to="/atendimentos/novo"
        >Cadastrar atendimento →</RouterLink
      >
    </div>
    <AtendimentosTable v-else :atendimentos="filtrados" @excluir="excluir" />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from "vue";
import { atendimentos } from "../services/api";
import AtendimentosTable from "../components/AtendimentosTable.vue";
const lista = ref([]),
  carregando = ref(true),
  erro = ref(""),
  busca = ref(""),
  filtro = ref("");
const filtrados = computed(() =>
  lista.value.filter(
    (a) =>
      (!filtro.value || a.status === filtro.value) &&
      `${a.nome_cliente} ${a.responsaveis?.nome || ""}`
        .toLocaleLowerCase("pt-BR")
        .includes(busca.value.toLocaleLowerCase("pt-BR")),
  ),
);
async function carregar() {
  carregando.value = true;
  erro.value = "";
  try {
    lista.value = (await atendimentos.listar()).data;
  } catch {
    erro.value = "Não foi possível carregar os atendimentos.";
  } finally {
    carregando.value = false;
  }
}
async function excluir(id) {
  if (!confirm("Deseja excluir este atendimento?")) return;
  try {
    await atendimentos.remover(id);
    lista.value = lista.value.filter((a) => a.id !== id);
  } catch {
    erro.value = "Não foi possível excluir o atendimento.";
  }
}
onMounted(carregar);
</script>

<style scoped>
.top {
  display: flex;
  align-items: end;
  justify-content: space-between;
  gap: 20px;
  margin-bottom: 32px;
}
.top .btn {
  padding: 12px 18px;
  font-weight: 800;
  font-size: 13px;
  border-radius: 9px;
  white-space: nowrap;
}
.toolbar {
  display: flex;
  gap: 12px;
  align-items: center;
  margin-bottom: 18px;
}
.search {
  display: flex;
  align-items: center;
  flex: 1;
  background: #fffefa;
  border: 1px solid #e9e0d6;
  border-radius: 10px;
  padding: 0 14px;
}
.search span {
  color: #a58554;
  font-size: 25px;
  line-height: 1;
}
.search input {
  border: 0;
  outline: 0;
  width: 100%;
  padding: 12px;
  background: transparent;
  font-size: 13px;
}
.toolbar select {
  background: #fffefa;
  border: 1px solid #e9e0d6;
  border-radius: 10px;
  padding: 12px;
  color: #5a4737;
  font-size: 13px;
}
.count {
  color: #94887b;
  font-size: 12px;
  white-space: nowrap;
}
.feedback {
  min-height: 260px;
  background: #fffefa;
  border: 1px solid #eee7de;
  border-radius: 15px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  color: #817466;
}
.feedback strong {
  color: #442d1d;
  font-size: 18px;
}
.feedback p {
  margin-top: 6px;
}
.feedback a,
.feedback button {
  color: #a77b33;
  border: 0;
  background: transparent;
  font-weight: 800;
}
.feedback.error {
  color: #ad3e2f;
}
.empty-icon {
  display: grid;
  place-items: center;
  width: 60px;
  height: 60px;
  background: #f7ebd3;
  border-radius: 16px;
  font-size: 30px;
  color: #ac7e33;
  margin-bottom: 15px;
}
@media (max-width: 650px) {
  .top {
    align-items: stretch;
    flex-direction: column;
  }
  .top .btn {
    align-self: flex-start;
  }
  .toolbar {
    flex-wrap: wrap;
  }
  .search {
    min-width: 100%;
  }
  .count {
    margin-left: auto;
  }
}
</style>
