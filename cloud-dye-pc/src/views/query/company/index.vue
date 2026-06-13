<template>
  <div class="company-daily">
    <h3 class="title">全厂生产日报总览</h3>
    <div class="report-date">报表日期：{{ today }}</div>

    <el-row :gutter="20" style="margin-bottom: 20px;">
      <el-col :span="6">
        <el-card shadow="hover">
          <template #header><span>今日投坯</span></template>
          <div class="card-value">{{ todayReport.rowclothNum }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <template #header><span>今日成品</span></template>
          <div class="card-value">{{ todayReport.productNum }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <template #header><span>今日入库</span></template>
          <div class="card-value">{{ todayReport.inNum }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <template #header><span>今日出库</span></template>
          <div class="card-value">{{ todayReport.outNum }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20" style="margin-bottom: 20px;">
      <el-col :span="8">
        <div ref="chart1" style="height: 320px;"></div>
      </el-col>
      <el-col :span="8">
        <div ref="chart2" style="height: 320px;"></div>
      </el-col>
      <el-col :span="8">
        <div ref="chart3" style="height: 320px;"></div>
      </el-col>
    </el-row>

    <el-row :gutter="20">
      <el-col :span="12">
        <div ref="chart4" style="height: 320px;"></div>
      </el-col>
      <el-col :span="12">
        <div ref="chart5" style="height: 320px;"></div>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import { ref, computed, reactive, onMounted, nextTick } from "vue";
import { get, ddo } from "@/common";
import * as echarts from "echarts";

const today = computed(() => {
  const d = new Date();
  return `${d.getFullYear()}-${(d.getMonth() + 1).toString().padStart(2, '0')}-${d.getDate().toString().padStart(2, '0')}`;
});

const todayReport = ref({
  rowclothNum: 0, productNum: 0, qualifiedRate: '0%',
  level_1_num: 0, level_2_num: 0, level_3_num: 0, level_4_num: 0,
  inNum: 0, outNum: 0,
});

const chart1 = ref(); const chart2 = ref(); const chart3 = ref(); const chart4 = ref(); const chart5 = ref();
let chartObj1, chartObj2, chartObj3, chartObj4, chartObj5;

const makeChart = (chartRef, option) => {
  const chartObj = echarts.init(chartRef.value);
  chartObj.setOption(option);
  return chartObj;
};

onMounted(() => {
  nextTick(() => {
    chartObj1 = makeChart(chart1, typeOption);
    chartObj2 = makeChart(chart2, qualifiedOption);
    chartObj3 = makeChart(chart3, levelPieOption);
    chartObj4 = makeChart(chart4, monthNumOption);
    chartObj5 = makeChart(chart5, storeInOutOption);
  });
});

// 产品类型统计
const typeOption = reactive({
  title: { text: '年度计划进展' },
  tooltip: { trigger: 'axis' },
  legend: { orient: 'horizontal', right: 5, top: 30 },
  dataset: { source: [] },
  xAxis: { type: 'category' },
  yAxis: { type: 'value', name: '产量(千米)' },
  series: [{ type: 'bar' }, { type: 'bar' }, { type: 'bar' }],
});

// 合格率仪表盘
const qualifiedOption = reactive({
  series: [{
    type: 'gauge', progress: { show: true, width: 10 },
    axisLine: { lineStyle: { width: 10 } },
    axisTick: { show: false },
    splitLine: { length: 5, lineStyle: { width: 2, color: '#999' } },
    axisLabel: { distance: 15, color: '#999', fontSize: 13 },
    anchor: { show: true, showAbove: true, size: 25, itemStyle: { borderWidth: 10 } },
    title: { show: false },
    detail: { valueAnimation: true, fontSize: 14, offsetCenter: [0, '75%'], formatter: (v) => '合格率(%)\n' + v },
    data: [{ value: 70 }]
  }]
});

// 产品等级饼图
const levelPieOption = reactive({
  title: { text: '产品质量构成', left: 'center' },
  tooltip: { trigger: 'item' },
  legend: { orient: 'vertical', left: 'right' },
  series: [{ name: '等级', type: 'pie', radius: '50%', data: [], emphasis: { itemStyle: { shadowBlur: 10, shadowOffsetX: 0, shadowColor: 'rgba(0, 0, 0, 0.5)' } } }]
});

// 月产量走势
const monthNumOption = reactive({
  title: { text: '月产量走势' },
  tooltip: { trigger: 'axis' },
  legend: { data: ['计划', '投坯', '成品'], right: 30 },
  grid: { left: '3%', right: '4%', bottom: '3%', containLabel: true },
  xAxis: { type: 'category', boundaryGap: false, data: [] },
  yAxis: { type: 'value', name: '产量(千米)' },
  series: [
    { name: '计划', type: 'line', data: [] },
    { name: '投坯', type: 'line', data: [] },
    { name: '成品', type: 'line', data: [] }
  ],
});

// 出入库
const storeInOutOption = reactive({
  title: { text: '年度出入库情况' },
  tooltip: { trigger: 'axis' },
  legend: { data: ['入库', '出库'], top: 4, right: 70 },
  toolbox: { show: true, feature: { magicType: { show: true, type: ['line', 'bar'] } } },
  calculable: true,
  xAxis: [{ type: 'category', data: [] }],
  yAxis: [{ type: 'value', name: '产量(千米)' }],
  series: [
    { name: '入库', type: 'bar', data: [] },
    { name: '出库', type: 'bar', data: [] }
  ]
});

const refreshChart = (chartObj, option) => {
  if (!chartObj) { nextTick(() => refreshChart(chartObj, option)); }
  else { chartObj.setOption(option); }
};

// 获取今日数据
get("/report/charts/today").then((result) => { todayReport.value = result.data; });

// 类型统计
get("/report/charts/type").then((result) => {
  const source = [['type', '计划量', '投坯量', '成品量']];
  result.data.forEach((item) => {
    source.push([ddo.text('prodTypes', item.type), item.planNUm / 1000, item.rowclothNum / 1000, item.productNum / 1000]);
  });
  typeOption.dataset.source = source;
  refreshChart(chartObj1, typeOption);
});

// 合格率
get("/report/charts/qualified-rate").then((result) => {
  qualifiedOption.series[0].data = [{ value: Math.round(result.data * 10000) / 100 }];
  refreshChart(chartObj2, qualifiedOption);
});

// 等级分布
get("/report/charts/level-num").then((result) => {
  levelPieOption.series[0].data = result.data.map((item) => ({ value: item.product_num, name: ddo.text('prodLevels', item.product_level) }));
  refreshChart(chartObj3, levelPieOption);
});

// 月产量
get("/report/charts/month-num").then((result) => {
  monthNumOption.xAxis.data = result.data.months.map((item) => item + '月');
  monthNumOption.series[0].data = result.data.planNums.map((num) => num / 1000);
  monthNumOption.series[1].data = result.data.rowclothNums.map((num) => num / 1000);
  monthNumOption.series[2].data = result.data.productNums.map((num) => num / 1000);
  refreshChart(chartObj4, monthNumOption);
});

// 出入库
get("/report/charts/store-inout").then((result) => {
  const xAxisData = [];
  for (let i = 1; i <= result.data.nowMonth; i++) xAxisData.push(i + '月');
  storeInOutOption.xAxis.data = xAxisData;
  storeInOutOption.series[0].data = result.data.inNums.map((num) => num / 1000);
  storeInOutOption.series[1].data = result.data.outNums.map((num) => num / 1000);
  refreshChart(chartObj5, storeInOutOption);
});
</script>

<style scoped>
.company-daily { padding: 10px; }
.title { text-align: center; font-size: 22px; font-weight: bold; margin-bottom: 5px; letter-spacing: 8px; }
.report-date { text-align: center; color: #909399; margin-bottom: 20px; }
.card-value { font-size: 28px; font-weight: bold; color: #409eff; text-align: center; padding: 10px 0; }
.unit { font-size: 14px; color: #909399; }
</style>
