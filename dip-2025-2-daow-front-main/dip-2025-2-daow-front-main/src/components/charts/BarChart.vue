<template>
  <canvas ref="canvas"></canvas>
</template>

<script>
import { Bar } from "vue-chartjs";
import { Chart, BarElement, CategoryScale, LinearScale } from "chart.js";

Chart.register(BarElement, CategoryScale, LinearScale);

export default {
  extends: Bar,
  props: ["chartData"],
  mounted() {
    this.renderChart(this.chartData, { responsive: true, maintainAspectRatio: false });
  }
};
</script>
