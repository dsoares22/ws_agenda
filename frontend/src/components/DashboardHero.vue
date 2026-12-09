<template>
  <section class="hero">
    <div>
      <span class="hero-eyebrow">AGENDA DA EQUIPE</span>
      <h2>Atendimentos da equipe.</h2>
      <p>
        Veja os compromissos cadastrados e acompanhe os atendimentos dos
        clientes.
      </p>
      <RouterLink to="/atendimentos/novo" class="hero-action"
        >＋ Agendar atendimento <span>↗</span></RouterLink
      >
    </div>
    <div class="hero-art" aria-hidden="true">
      <div class="orbit orbit-one"></div>
      <div class="orbit orbit-two"></div>
      <div class="art-card">
        <img class="art-logo" src="/ws-symbol.png" alt="" /><strong>{{
          dia
        }}</strong
        ><small>{{ mes }}</small
        ><i>● ● ●</i>
      </div>
    </div>
  </section>
</template>

<script setup>
import { RouterLink } from "vue-router";
const dataAtual = new Date();
const dia = new Intl.DateTimeFormat("pt-BR", { day: "2-digit" }).format(
  dataAtual,
);
const mes = new Intl.DateTimeFormat("pt-BR", { month: "short" })
  .format(dataAtual)
  .toUpperCase()
  .replace(".", "");
</script>

<style scoped>
.hero {
  min-height: 275px;
  background: #4c3020;
  border-radius: 22px;
  color: #fff;
  padding: 38px 48px;
  display: flex;
  justify-content: space-between;
  overflow: hidden;
  position: relative;
  box-shadow: 0 20px 32px #4c302020;
}
.hero > div:first-child {
  position: relative;
  z-index: 1;
  max-width: 570px;
}
.hero-eyebrow {
  color: #e7bc69;
  font-size: 10px;
  font-weight: 800;
  letter-spacing: 0.19em;
}
.hero h2 {
  font:
    800 clamp(2rem, 4vw, 3.1rem)/1.15 Manrope,
    sans-serif;
  letter-spacing: -0.06em;
  margin: 17px 0 11px;
}
.hero p {
  max-width: 480px;
  color: #d3c3b6;
  font-size: 14px;
  line-height: 1.7;
  margin-bottom: 23px;
}
.hero-action,
.hero-action:hover,
.hero-action:focus-visible {
  text-decoration: none;
}
.hero-action {
  display: inline-flex;
  align-items: center;
  gap: 28px;
  background: #d2a44b;
  padding: 12px 17px;
  border-radius: 9px;
  color: #402a1c;
  font-weight: 800;
  font-size: 13px;
}
.hero-action:hover {
  background: #e3b860;
}
.hero-art {
  width: 300px;
  position: relative;
  flex-shrink: 0;
}
.orbit {
  border: 1px solid #aa84534f;
  border-radius: 50%;
  position: absolute;
}
.orbit-one {
  width: 360px;
  height: 360px;
  top: -120px;
  right: -50px;
}
.orbit-two {
  width: 270px;
  height: 270px;
  top: -74px;
  right: -7px;
}
.art-card {
  position: absolute;
  top: 11px;
  right: 80px;
  width: 155px;
  height: 205px;
  border-radius: 14px;
  background: linear-gradient(140deg, #e3b766, #bf8d39);
  color: #472b19;
  transform: rotate(9deg);
  box-shadow:
    15px 15px 0 #ffffff10,
    0 15px 30px #170d083f;
  padding: 20px;
  display: flex;
  flex-direction: column;
}
.art-card span {
  font-size: 9px;
  letter-spacing: 0.15em;
  font-weight: 800;
}
.art-logo {
  width: 33px;
  height: 33px;
  object-fit: contain;
  filter: brightness(0) saturate(100%) opacity(0.8);
}
.art-card strong {
  font:
    800 75px/1 Manrope,
    sans-serif;
  margin-top: 28px;
}
.art-card small {
  font-size: 20px;
  font-weight: 800;
}
.art-card i {
  margin-top: auto;
  letter-spacing: 0.3em;
  font-size: 8px;
}
@media (max-width: 850px) {
  .hero-art {
    display: none;
  }
}
@media (max-width: 550px) {
  .hero {
    padding: 30px 25px;
  }
}
</style>
