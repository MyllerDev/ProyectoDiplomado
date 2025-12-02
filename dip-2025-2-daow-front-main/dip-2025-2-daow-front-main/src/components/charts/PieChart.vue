<template>
  <canvas ref="canvas"></canvas>
</template>

<script>
import { Pie } from "vue-chartjs";
import { Chart, ArcElement, Tooltip, Legend } from "chart.js";

Chart.register(ArcElement, Tooltip, Legend);

export default {
  extends: Pie,
  props: ["chartData"],
  mounted() {
    this.renderChart(this.chartData, { responsive: true, maintainAspectRatio: false });
  }
};
</script>
