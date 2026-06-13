<template>
  <el-row style="margin: 5px 0px; height: 29px">
    <span style="vertical-align: middle; display: inline-block; padding-top: 2px; font-size: 13px;">查询条件：</span>
    <el-tag
      style="margin: 0px 5px 5px 0px"
      v-for="tag in tags"
      :key="tag.prop || tag.start + '_' + tag.end"
      closable
      @close="removeTag(tag)"
    >
      {{ tag.desc }}：{{ tag.value }}
    </el-tag>
  </el-row>
  <el-form :inline="true" :model="query" label-width="45px" style="margin-bottom: 10px; position: relative; z-index: 100">
    <el-row>
      <el-form-item label="状态" style="width: 150px" :style="elFormItemStyle">
        <el-select style="width: 140px" v-model="query.pd_id" @change="getPage(1)">
          <el-option label="全部" value=""></el-option>
          <el-option :label="item.label" :value="item.value" v-for="item in ddo.groupStatus" :key="item.value"></el-option>
        </el-select>
      </el-form-item>
      <el-form-item label="组号" style="width: 240px" :style="elFormItemStyle">
        <el-input v-model="query.group_id"></el-input>
      </el-form-item>
      <el-form-item label-width="60px" label="计划号" style="width: 190px" :style="elFormItemStyle">
        <el-input v-model="query.plan_id"></el-input>
      </el-form-item>
      <el-form-item label="类型" style="width: 140px" :style="elFormItemStyle">
        <el-select style="width: 140px" v-model="query.plan_type" @change="getPage(1)">
          <el-option label="全部" value=""></el-option>
          <el-option :label="item.label" :value="item.value" v-for="item in ddo.prodTypes" :key="item.value"></el-option>
        </el-select>
      </el-form-item>
      <el-form-item :style="elFormItemStyle">
        <el-button :icon="Search" circle @click="getPage(1)"></el-button>
      </el-form-item>

      <el-form-item v-show="queryMore" :style="elFormItemStyle">
        <el-tooltip effect="dark" content="简化" placement="top-start">
          <el-button :icon="Fold" circle @click="queryMore = false"></el-button>
        </el-tooltip>
      </el-form-item>
      <el-form-item v-show="!queryMore" :style="elFormItemStyle">
        <el-tooltip effect="dark" content="更多筛选" placement="top-start">
          <el-button :icon="Expand" circle @click="queryMore = true"></el-button>
        </el-tooltip>
      </el-form-item>
    </el-row>

    <transition name="slide-fade">
      <div v-show="queryMore" style="position: absolute; top: 48px; left: 0px; background-color: white; box-shadow: 0px 15px 15px 0px rgba(0, 0, 0, 0.1); border-radius: 5px;">
        <el-row>
          <el-form-item label="客户" style="width: 230px" :style="elFormItemStyle">
            <el-select style="width: 140px" v-model="query.group_cus" @change="getPage(1)">
              <el-option label="全部" value=""></el-option>
              <el-option :label="item.info_name" :value="item.info_id" v-for="item in cusList" :key="item.info_id"></el-option>
            </el-select>
          </el-form-item>
          <el-form-item label="规格" style="width: 230px" :style="elFormItemStyle">
            <el-select style="width: 140px" v-model="query.group_std" @change="getPage(1)">
              <el-option label="全部" value=""></el-option>
              <el-option :label="item.info_name" :value="item.info_id" v-for="item in stdList" :key="item.info_id"></el-option>
            </el-select>
          </el-form-item>
          <el-form-item label="花色" style="width: 230px" :style="elFormItemStyle">
            <el-select style="width: 140px" v-model="query.group_color" @change="getPage(1)">
              <el-option label="全部" value=""></el-option>
              <el-option :label="item.info_name" :value="item.info_id" v-for="item in colorList" :key="item.info_id"></el-option>
            </el-select>
          </el-form-item>
        </el-row>
      </div>
    </transition>
  </el-form>

  <el-table
    :data="page.list"
    :stripe="true"
    :fit="true"
    :max-height="tableMaxHeight"
    style="width: 100%; flex: auto"
  >
    <el-table-column prop="group_id" label="组号" width="190" />
    <el-table-column prop="plan_id" label="计划号" width="130" />
    <el-table-column prop="pd_id" label="当前状态" width="80">
      <template #default="{ row }">
        <span style="font-weight:bold;">{{ ddo.text("groupStatus", row.pd_id) }}</span>
      </template>
    </el-table-column>
    <el-table-column prop="plan_type" label="产品类型" width="80">
      <template #default="{ row }">
        {{ ddo.text("prodTypes", row.plan_type) }}
      </template>
    </el-table-column>
    <el-table-column prop="group_num" label="投坯量(米)" width="80" />
    <el-table-column prop="pretreat_num" label="前处理量(米)" width="90" />
    <el-table-column prop="dye_num" label="染色量(米)" width="80" />
    <el-table-column prop="print_num" label="印花量(米)" width="80" />
    <el-table-column prop="arrange_num" label="整理量(米)" width="80" />
    <el-table-column prop="check_num" label="质检量(米)" width="80" />
    <el-table-column prop="std_name" label="规格" />
    <el-table-column prop="color_name" label="花色" />
    <el-table-column prop="cus_name" label="客户" />
    <el-table-column prop="pn_per" label="操作人" width="100" />
    <el-table-column prop="pn_date" label="操作时间" width="120" />
  </el-table>
  <el-pagination
    style="margin-top: 22px"
    small
    layout="sizes,prev, pager, next, jumper, ->, total"
    :total="page.total"
    v-model:page-size="query.pageSize"
    v-model:current-page="query.pageNum"
    :page-sizes="[1, 3, 5, 10, 15, 20, 30, 100]"
    @current-change="getPage"
    @size-change="getPage(1)"
  />
</template>

<script setup>
import { ref, reactive, computed } from "vue";
import { tip, get, ddo } from "@/common";
import { Expand, Fold, Search } from "@element-plus/icons-vue";

const elFormItemStyle = { margin: "0px 16px 15px 0px" };
const tableMaxHeight = computed(() => ddo.homeElCardBodyHeight - 120);
const queryMore = ref(false);

//获取基础信息
const infoList = ref([]);
const cusList = computed(() => infoList.value.filter((item) => item.info_type === 1));
const stdList = computed(() => infoList.value.filter((item) => item.info_type === 2));
const colorList = computed(() => infoList.value.filter((item) => item.info_type === 3));
const getInfoList = () => {
  get("/plan/manager/info").then((result) => {
    infoList.value = result.data;
  });
};
getInfoList();

const query = reactive({
  pageNum: 1,
  pageSize: 10,
  group_id: "",
  plan_id: "",
  plan_type: "",
  group_cus: "",
  group_std: "",
  group_color: "",
  pd_id: "",
});

const getInfoName = (propVal, someList) => {
  const theItem = someList.value.find((item) => item.info_id == propVal);
  return theItem && theItem.info_name;
};
const queryTagMeta = [
  { range: false, desc: "组号", prop: "group_id" },
  { range: false, desc: "计划号", prop: "plan_id" },
  { range: false, desc: "状态", prop: "pd_id", getValue: (propVal) => ddo.text("groupStatus", propVal) },
  { range: false, desc: "产品客户", prop: "group_cus", getValue: (propVal) => getInfoName(propVal, cusList) },
  { range: false, desc: "产品规格", prop: "group_std", getValue: (propVal) => getInfoName(propVal, stdList) },
  { range: false, desc: "产品花色", prop: "group_color", getValue: (propVal) => getInfoName(propVal, colorList) },
  { range: false, desc: "产品类型", prop: "plan_type", getValue: (propVal) => ddo.text("prodTypes", propVal) },
];

const tags = computed(() => {
  const arr = [];
  queryTagMeta.forEach((meta) => {
    if (meta.range) {
      (query[meta.start] || query[meta.end]) && arr.push({ ...meta, value: meta.getValue ? meta.getValue(query[meta.start], query[meta.end]) : `${query[meta.start]} ~ ${query[meta.end]}` });
    } else {
      (query[meta.prop] || query[meta.prop] === false) && arr.push({ ...meta, value: meta.getValue ? meta.getValue(query[meta.prop]) : query[meta.prop] });
    }
  });
  return arr;
});

const removeTag = (tag) => {
  if (tag.range) {
    query[tag.start] = typeof query[tag.start] === "number" ? 0 : "";
    query[tag.end] = typeof query[tag.end] === "number" ? 0 : "";
  } else {
    query[tag.prop] = typeof query[tag.prop] === "number" ? 0 : "";
  }
  getPage(1);
};

const page = ref({ total: 0 });
const getPage = (pageNo) => {
  query.pageNum = pageNo || 1;
  get("/process/group", query).then((result) => {
    page.value = result.data;
    query.pageNum = page.value.current;
    query.pageSize = page.value.pageSize;
  });
};
getPage(1);
</script>

<style scoped>
.slide-fade-enter-active { transition: all 0.2s cubic-bezier(1, 0.5, 0.8, 1); }
.slide-fade-leave-active { transition: all 0.2s cubic-bezier(1, 0.5, 0.8, 1); }
.slide-fade-enter-from, .slide-fade-leave-to { transform: translateY(300px); opacity: 0; }
</style>
