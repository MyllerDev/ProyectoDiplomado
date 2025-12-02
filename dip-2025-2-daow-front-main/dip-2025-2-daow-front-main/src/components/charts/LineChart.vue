<template>
  <canvas ref="canvas"></canvas>
</template>

<script>
import { Line } from "vue-chartjs";
import { Chart, LineElement, PointElement, LinearScale, Title, CategoryScale } from "chart.js";

Chart.register(LineElement, PointElement, LinearScale, Title, CategoryScale);

export default {
  extends: Line,
  props: ["chartData"],
  mounted() {
    if (this.chartData) {
      this.renderChart(this.chartData, { responsive: true, maintainAspectRatio: false });
    }
  },
};
</script>
