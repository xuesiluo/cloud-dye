<template>
  <div class="workshop-daily">
    <h3 class="title">车间生产日报</h3>
    <div class="report-date">报表日期：{{ today }}</div>

    <el-row :gutter="20" style="margin-bottom: 20px;">
      <el-col :span="8">
        <el-card shadow="hover">
          <template #header><span>今日投坯</span></template>
          <div class="card-value">{{ todayReport.rowclothNum }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
      <el-col :span="8">
        <el-card shadow="hover">
          <template #header><span>今日成品</span></template>
          <div class="card-value">{{ todayReport.productNum }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
      <el-col :span="8">
        <el-card shadow="hover">
          <template #header><span>今日合格率</span></template>
          <div class="card-value">{{ todayReport.qualifiedRate }}</div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20" style="margin-bottom: 20px;">
      <el-col :span="6">
        <el-card shadow="hover">
          <template #header><span>一等品</span></template>
          <div class="card-value">{{ todayReport.level_1_num }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <template #header><span>二等品</span></template>
          <div class="card-value">{{ todayReport.level_2_num }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <template #header><span>三等品</span></template>
          <div class="card-value">{{ todayReport.level_3_num }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <template #header><span>等外品</span></template>
          <div class="card-value">{{ todayReport.level_4_num }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="20">
      <el-col :span="12">
        <el-card shadow="hover">
          <template #header><span>今日入库</span></template>
          <div class="card-value">{{ todayReport.inNum }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card shadow="hover">
          <template #header><span>今日出库</span></template>
          <div class="card-value">{{ todayReport.outNum }} <span class="unit">米</span></div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import { ref, computed } from "vue";
import { get } from "@/common";

const today = computed(() => {
  const d = new Date();
  return `${d.getFullYear()}-${(d.getMonth() + 1).toString().padStart(2, '0')}-${d.getDate().toString().padStart(2, '0')}`;
});

const todayReport = ref({
  rowclothNum: 0,
  productNum: 0,
  qualifiedRate: '0%',
  level_1_num: 0,
  level_2_num: 0,
  level_3_num: 0,
  level_4_num: 0,
  inNum: 0,
  outNum: 0,
});

const getTodayReport = () => {
  get("/report/charts/today").then((result) => {
    todayReport.value = result.data;
  });
};
getTodayReport();
</script>

<style scoped>
.workshop-daily { padding: 10px; }
.title { text-align: center; font-size: 22px; font-weight: bold; margin-bottom: 5px; letter-spacing: 6px; }
.report-date { text-align: center; color: #909399; margin-bottom: 20px; }
.card-value { font-size: 28px; font-weight: bold; color: #409eff; text-align: center; padding: 10px 0; }
.unit { font-size: 14px; color: #909399; }
</style>
