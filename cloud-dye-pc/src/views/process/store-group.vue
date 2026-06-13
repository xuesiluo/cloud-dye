<template>
  <el-row
    style="
      margin: 5px 0px 0px;
      height: 43px;
      display: flex;
      flex-wrap: nowrap;
      overflow: auto;
    "
  >
    <span
      style="
        vertical-align: middle;
        display: inline-block;
        padding-top: 2px;
        font-size: 13px;
        flex: none;
      "
      >查询条件：</span
    >
    <el-tag
      style="margin: 0px 5px 5px 0px; flex: none"
      v-for="tag in tags"
      :key="tag.prop || tag.start + '_' + tag.end"
      closable
      @close="removeTag(tag)"
    >
      {{ tag.desc }}：{{ tag.value }}
    </el-tag>
  </el-row>
  <el-form
    :inline="true"
    :model="query"
    label-width="45px"
    style="margin-bottom: 10px; position: relative; z-index: 100"
  >
    <el-row>
      <!-- 状态 -->
      <el-form-item label="状态" style="width: 150px" :style="elFormItemStyle">
        <el-select style="width: 180px" v-model="query.pd_id" @change="getPage(1)">
          <el-option label="全部" value=""></el-option>
          <el-option
            :label="item.label"
            :value="item.value"
            v-for="item in statusList"
            :key="item.value"
          ></el-option>
        </el-select>
      </el-form-item>

      <!-- 客户 -->
      <el-form-item label="客户" style="width: 230px" :style="elFormItemStyle">
        <el-select style="width: 180px" v-model="query.store_cus" @change="getPage(1)">
          <el-option label="全部" value=""></el-option>
          <el-option
            :label="item.info_name"
            :value="item.info_id"
            v-for="item in cusList"
            :key="item.info_id"
          ></el-option>
        </el-select>
      </el-form-item>

      <el-form-item label="类型" style="width: 140px" :style="elFormItemStyle">
        <el-select style="width: 180px" v-model="query.plan_type" @change="getPage(1)">
          <el-option label="全部" value=""></el-option>
          <el-option
            :label="item.label"
            :value="item.value"
            v-for="item in ddo.prodTypes"
            :key="item.value"
          ></el-option>
        </el-select>
      </el-form-item>

      <el-form-item label="规格" style="width: 230px" :style="elFormItemStyle">
        <el-select style="width: 180px" v-model="query.store_std" @change="getPage(1)">
          <el-option label="全部" value=""></el-option>
          <el-option
            :label="item.info_name"
            :value="item.info_id"
            v-for="item in stdList"
            :key="item.info_id"
          ></el-option>
        </el-select>
      </el-form-item>
      <el-form-item label="花色" style="width: 230px" :style="elFormItemStyle">
        <el-select style="width: 180px" v-model="query.store_color" @change="getPage(1)">
          <el-option label="全部" value=""></el-option>
          <el-option
            :label="item.info_name"
            :value="item.info_id"
            v-for="item in colorList"
            :key="item.info_id"
          ></el-option>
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
          <el-button
            :icon="Expand"
            circle
            @click="queryMore = true"
          ></el-button>
        </el-tooltip>
      </el-form-item>
    </el-row>

    <transition name="slide-fade">
      <div
        v-show="queryMore"
        style="
          position: absolute;
          top: 48px;
          left: 0px;
          background-color: white;
          box-shadow: 0px 15px 15px 0px rgba(0, 0, 0, 0.1);
          border-radius: 5px;
        "
      >
        <el-row>
          <!-- 包装号 -->
          <el-form-item
            label="包号"
            style="width: 180px"
            :style="elFormItemStyle"
          >
            <el-input v-model="query.store_id"></el-input>
          </el-form-item>

          <el-form-item
            label-width="60px"
            label="计划号"
            style="width: 190px"
            :style="elFormItemStyle"
          >
            <el-input v-model="query.plan_id"></el-input>
          </el-form-item>

          <el-form-item
            label="组号"
            style="width: 240px"
            :style="elFormItemStyle"
          >
            <el-input v-model="query.group_id"></el-input>
          </el-form-item>

          <el-form-item
            label-width="60px"
            label="成品号"
            style="width: 240px"
            :style="elFormItemStyle"
          >
            <el-input v-model="query.product_id"></el-input>
          </el-form-item>
        </el-row>

        <el-row>
          <el-form-item
            label-width="60px"
            label="操作人"
            style="width: 150px"
            :style="elFormItemStyle"
          >
            <el-input v-model="query.per"></el-input>
          </el-form-item>
          <el-form-item
            label="日期"
            style="width: 350px"
            :style="elFormItemStyle"
          >
            <el-col :span="11">
              <el-form-item style="width: 140px">
                <el-date-picker
                  v-model="query.date_start"
                  type="date"
                  value-format="YYYY-MM-DD"
                  placeholder="开始日期"
                />
              </el-form-item>
            </el-col>
            <el-col :span="2" style="text-align: center">
              <span style="color: #cccccc"> - </span>
            </el-col>
            <el-col :span="11">
              <el-form-item style="width: 140px">
                <el-date-picker
                  v-model="query.date_end"
                  type="date"
                  value-format="YYYY-MM-DD"
                  placeholder="结束日期"
                />
              </el-form-item>
            </el-col>
          </el-form-item>

          <el-form-item
            label="包装量"
            label-width="60px"
            style="width: 300px"
            :style="elFormItemStyle"
          >
            <el-col :span="11">
              <el-form-item style="width: 110px">
                <el-input-number
                  v-model="query.store_num_start"
                  :min="0"
                  :max="9999999"
                  controls-position="right"
                  :precision="0"
                  :step="1"
                />
              </el-form-item>
            </el-col>
            <el-col :span="2" style="text-align: center">
              <span style="color: #cccccc"> - </span>
            </el-col>
            <el-col :span="11">
              <el-form-item style="width: 110px">
                <el-input-number
                  v-model="query.store_num_end"
                  :min="0"
                  :max="9999999"
                  controls-position="right"
                  :precision="0"
                  :step="1"
                />
              </el-form-item>
            </el-col>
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
    <el-table-column fixed="left" prop="store_id" label="包装号" width="130" />
    <el-table-column fixed="left" prop="plan_type" label="产品类型" width="80">
      <template #default="{ row }">
        {{ ddo.text("prodTypes", row.plan_type) }}
      </template>
    </el-table-column>
    <el-table-column fixed="left" prop="std_name" label="规格" />
    <el-table-column fixed="left" prop="color_name" label="花色" />
    <el-table-column fixed="left" prop="cus_name" label="客户" />
    <el-table-column fixed="left" prop="product_level" label="等级" width="80">
      <template #default="{ row }">
        <span style="padding:5px;border-radius:6px;font-size:14px;" :style="{color:({'01':'#67C23A','02':'#E6A23C','03':'#F56C6C','04':'#73767a'})[row.product_level],backgroundColor:({'01':'#e1f3d8','02':'#faecd8','03':'#fde2e2','04':'#e9e9eb'})[row.product_level]}" >{{ ddo.text("prodLevels", row.product_level) }}</span>
      </template>
    </el-table-column>
    <el-table-column
      fixed="left"
      prop="store_num"
      label="包装量(米)"
      width="80"
    />
    <el-table-column prop="pd_id" label="状态" width="80">
      <template #default="{ row }">
        <span
          style="font-weight: bold"
          :style="{
            color: row.pd_id >= descObj.currentPdId ? '#95d475' : '#E6A23C',
          }"
          >{{ ddo.text("storeStatus", row.pd_id) }}</span
        >
      </template>
    </el-table-column>
    <el-table-column prop="plan_id" label="计划号" width="130" />
    <el-table-column prop="group_id" label="组号" width="190" />
    <el-table-column prop="product_id" label="成品号" width="130" />
    <el-table-column prop="pn_date" label="日期" width="100" />
    <el-table-column prop="pn_per" label="操作人" width="110" />
    <el-table-column fixed="right" label="操作" width="80">
      <template #default="{ row }">
        <el-button
          style="margin-left: 5px"
          v-if="props.descObj.previousPdIds.some((item) => item == row.pd_id)"
          type="danger"
          size="small"
          @click="execConfirm(row)"
          >{{descObj.markName}}</el-button
        >
      </template>
    </el-table-column>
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

  <group-details ref="groupDetailsRef"></group-details>
</template>

<script setup >
import { ref, reactive, onMounted, computed, watch } from "vue";
import { useRouter, useRoute } from "vue-router";
import { tip, get, post, put, del, ddo, elConfirm } from "@/common";

import { Expand, Fold, Search, ArrowDown } from "@element-plus/icons-vue";

const route = useRoute();
const elFormItemStyle = { margin: "0px 16px 15px 0px" };

const tableMaxHeight = computed(() => ddo.homeElCardBodyHeight - 200);

const queryMore = ref(false);

const props = defineProps({
  //获取基础信息
  infoList: {
    type: Array,
    default() {
      return [];
    },
  },

  descObj: {
    type: Object,
    default() {
      return {
        urlMark: "store",
        markName:'',

        previousPdIds: [1010],
        currentPdId: 1020,
      };
    },
  },
});

const statusList = computed(() => {
  return ddo.storeStatus.filter(
    (item) =>
      props.descObj.previousPdIds.some((pdid) => pdid == item.value) ||
      item.value >= props.descObj.currentPdId
  );
});

//获取基础信息
const cusList = computed(() =>
  props.infoList.filter((item) => item.info_type === 1)
);
const stdList = computed(() =>
  props.infoList.filter((item) => item.info_type === 2)
);
const colorList = computed(() =>
  props.infoList.filter((item) => item.info_type === 3)
);

//获取列表数据
const query = reactive({
  pageNum: 1,
  pageSize: 5,
  group_id: "",
  date_start: "",
  date_end: "",
  group_cus: "",
  plan_id: "",
  plan_type: "", // 产品类型
  group_std: "",
  group_color: "",
  group_num_start: 0, //计划查询范围起始数量值
  group_num_end: 0, //计划查询范围结束数量值
  per: "",
  pd_id: "",
});

//条件标签元数据
const getInfoName = (propVal, someList) => {
  const theItem = someList.value.find((item) => item.info_id == propVal);
  return theItem && theItem.info_name;
};
const queryTagMeta = [
  {
    range: false,
    desc: "状态",
    prop: "pd_id",
    getValue: (propVal) => ddo.text("groupStatus", propVal),
  },
  {
    range: false,
    desc: "产品客户",
    prop: "store_cus",
    getValue: (propVal) => getInfoName(propVal, cusList),
  },
  {
    range: false,
    desc: "产品类型",
    prop: "plan_type",
    getValue: (propVal) => ddo.text("prodTypes", propVal),
  },
  {
    range: false,
    desc: "产品规格",
    prop: "store_std",
    getValue: (propVal) => getInfoName(propVal, stdList),
  },
  {
    range: false,
    desc: "产品花色",
    prop: "store_color",
    getValue: (propVal) => getInfoName(propVal, colorList),
  },
  { range: false, desc: "包装号", prop: "store_id" },
  { range: false, desc: "计划号", prop: "plan_id" },
  { range: false, desc: "组号", prop: "group_id" },
  { range: false, desc: "成品号", prop: "product_id" },
  { range: false, desc: "操作人", prop: "per" },
  { range: false, desc: "操作人", prop: "per" },
  {
    range: true,
    desc: "操作日期",
    start: "date_start",
    end: "date_end",
  },
 
  
  {
    range: true,
    desc: "包装产量",
    start: "store_num_start",
    end: "store_num_end",
  },
  
];

//已选择条件标签
const tags = computed(() => {
  const arr = [];

  queryTagMeta.forEach((meta) => {
    if (meta.range) {
      (query[meta.start] || query[meta.end]) &&
        arr.push({
          ...meta,
          value: meta.getValue
            ? meta.getValue(query[meta.start], query[meta.end])
            : `${query[meta.start]} ~ ${query[meta.end]}`,
        });
    } else {
      (query[meta.prop] || query[meta.prop] === false) &&
        arr.push({
          ...meta,
          value: meta.getValue
            ? meta.getValue(query[meta.prop])
            : query[meta.prop],
        });
    }
  });
  return arr;
});

//删除条件标签
const removeTag = (tag) => {
  if (tag.range) {
    if (typeof query[tag.start] === "number") {
      query[tag.start] = 0;
      query[tag.end] = 0;
    } else {
      query[tag.start] = "";
      query[tag.end] = "";
    }
  } else {
    if (typeof query[tag.start] === "number") {
      query[tag.prop] = 0;
    } else {
      query[tag.prop] = "";
    }
  }
  getPage(1);
};

const page = ref({ total: 0 });

const getPage = (pageNo) => {
  query.pageNum = pageNo || 1;
  //previousPdIds
  query.previousPdIds = props.descObj.previousPdIds.join(",");
  get(`/process/${props.descObj.urlMark}`, query).then((result) => {
    page.value = result.data;
    query.pageNum = page.value.current;
    query.pageSize = page.value.pageSize;
  });
};

getPage(1);

//查看详情
import GroupDetails from "./common-group-details.vue";
const groupDetailsRef = ref();
const openDetails = (row) => {
  groupDetailsRef.value.open(row);
};

//确认
const execConfirm = (row) => {
  put(
    `/process/${props.descObj.urlMark}/done/${row.store_id}`,
    {},
    { title: "确认", message: "您确认该包装"+props.descObj.markName+"已完成吗？" }
  ).then((result) => {
    getPage(page.value.current);
    tip.success(props.descObj.markName + "成功！");
  });
};

const refresh = () => getPage(page.value.current);
defineExpose({ refresh });
</script>

<style scoped>
.x {
}

.slide-fade-enter-active {
  transition: all 0.2s cubic-bezier(1, 0.5, 0.8, 1);
}

.slide-fade-leave-active {
  /* transition: all .8s cubic-bezier(1.0, 0.5, 0.8, 1.0); */
  transition: all 0.2s cubic-bezier(1, 0.5, 0.8, 1);
}

.slide-fade-enter-from,
.slide-fade-leave-to {
  transform: translateY(300px);
  opacity: 0;
}
</style>