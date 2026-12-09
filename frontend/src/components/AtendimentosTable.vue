<template>
  <div class="table-wrap">
    <table>
      <thead>
        <tr>
          <th>CLIENTE</th>
          <th>DATA E HORÁRIO</th>
          <th>RESPONSÁVEL</th>
          <th>STATUS</th>
          <th><span class="sr-only">Ações</span></th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="a in atendimentos" :key="a.id">
          <td>
            <strong>{{ a.nome_cliente }}</strong
            ><small>{{ a.telefone }}</small>
          </td>
          <td>
            <strong>{{ formatarData(a.data) }}</strong
            ><small>{{ a.horario?.slice(0, 5) }}</small>
          </td>
          <td>{{ a.responsaveis?.nome || "—" }}</td>
          <td><StatusBadge :status="a.status" /></td>
          <td class="actions">
            <RouterLink :to="`/atendimentos/${a.id}`">Editar</RouterLink
            ><button @click="emit('excluir', a.id)">Excluir</button>
          </td>
        </tr>
      </tbody>
    </table>
  </div>
</template>

<script setup>
import StatusBadge from "./StatusBadge.vue";
defineProps({ atendimentos: { type: Array, required: true } });
const emit = defineEmits(["excluir"]);
function formatarData(data) {
  if (!data) return "";
  const [ano, mes, dia] = data.split("-");
  return `${dia}/${mes}/${ano}`;
}
</script>

<style scoped>
.table-wrap {
  background: #fffefa;
  border: 1px solid #eee7de;
  border-radius: 15px;
  overflow-x: auto;
  box-shadow: 0 10px 30px #422b1508;
}
table {
  width: 100%;
  min-width: 700px;
  border-collapse: collapse;
}
th {
  padding: 17px 20px;
  background: #f5f0e8;
  color: #8f7f6d;
  font-size: 10px;
  letter-spacing: 0.11em;
  font-weight: 800;
}
td {
  padding: 20px;
  border-top: 1px solid #f0eae2;
  color: #5d5044;
  font-size: 13px;
}
tbody tr:hover {
  background: #fdfaf5;
}
td strong,
td small {
  display: block;
}
td strong {
  color: #433023;
  font-weight: 800;
}
td small {
  color: #9d9185;
  margin-top: 3px;
}
.actions {
  white-space: nowrap;
  text-align: right;
}
.actions a,
.actions button {
  border: 0;
  background: transparent;
  color: #a77b33;
  font-size: 12px;
  font-weight: 800;
  padding: 7px;
}
.actions button {
  color: #b65243;
}
.sr-only {
  position: absolute;
  width: 1px;
  height: 1px;
  overflow: hidden;
  clip: rect(0, 0, 0, 0);
}
</style>
