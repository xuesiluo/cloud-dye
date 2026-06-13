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
      <el-form-item label="状态" style="width: 150px" :style="elFormItemStyle">
        <el-select style="width: 180px" v-model="pd_id" @change="getPage(1)">
          <el-option label="全部" value=""></el-option>
          <el-option
            :label="item.label"
            :value="item.value"
            v-for="item in statusList"
            :key="item.value"
          ></el-option>
        </el-select>
      </el-form-item>
      <el-form-item label="组号" style="width: 240px" :style="elFormItemStyle">
        <el-input v-model="group_id"></el-input>
      </el-form-item>

      <el-form-item
        label-width="60px"
        label="计划号"
        style="width: 190px"
        :style="elFormItemStyle"
      >
        <el-input v-model="plan_id"></el-input>
      </el-form-item>

      <el-form-item label="类型" style="width: 140px" :style="elFormItemStyle">
        <el-select style="width: 180px" v-model="plan_type" @change="getPage(1)">
          <el-option label="全部" :value="null"></el-option>
          <el-option
            :label="item.label"
            :value="item.value"
            v-for="item in ddo.prodTypes"
            :key="item.value"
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
          <el-form-item
            label="客户"
            style="width: 230px"
            :style="elFormItemStyle"
          >
            <el-select style="width: 180px" v-model="group_cus" @change="getPage(1)">
              <el-option label="全部" value=""></el-option>
              <el-option
                :label="item.info_name"
                :value="item.info_id"
                v-for="item in cusList"
                :key="item.info_id"
              ></el-option>
            </el-select>
          </el-form-item>

          <el-form-item
            label="规格"
            style="width: 230px"
            :style="elFormItemStyle"
          >
            <el-select style="width: 180px" v-model="group_std" @change="getPage(1)">
              <el-option label="全部" value=""></el-option>
              <el-option
                :label="item.info_name"
                :value="item.info_id"
                v-for="item in stdList"
                :key="item.info_id"
              ></el-option>
            </el-select>
          </el-form-item>
          <el-form-item
            label="花色"
            style="width: 230px"
            :style="elFormItemStyle"
          >
            <el-select style="width: 180px" v-model="group_color" @change="getPage(1)">
              <el-option label="全部" value=""></el-option>
              <el-option
                :label="item.info_name"
                :value="item.info_id"
                v-for="item in colorList"
                :key="item.info_id"
              ></el-option>
            </el-select>
          </el-form-item>
        </el-row>

        <el-row>
          <el-form-item
            label-width="60px"
            label="操作人"
            style="width: 150px"
            :style="elFormItemStyle"
          >
            <el-input v-model="per"></el-input>
          </el-form-item>
          <el-form-item
            label="日期"
            style="width: 300px"
            :style="elFormItemStyle"
          >
            <el-col :span="11">
              <el-form-item style="width: 120px">
                <el-date-picker
                  v-model="date_start"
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
              <el-form-item style="width: 120px">
                <el-date-picker
                  v-model="date_end"
                  type="date"
                  value-format="YYYY-MM-DD"
                  placeholder="结束日期"
                />
              </el-form-item>
            </el-col>
          </el-form-item>

          <el-form-item
            label="产量"
            style="width: 280px"
            :style="elFormItemStyle"
          >
            <el-col :span="11">
              <el-form-item style="width: 110px">
                <el-input-number
                  v-model="group_num_start"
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
                  v-model="group_num_end"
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
    <el-table-column fixed="left" prop="group_id" label="组号" width="190" />
    <el-table-column
      fixed="left"
      prop="group_num"
      label="投坯量(米)"
      width="80"
    />

    <template v-if="descObj.previousNode && isArray(descObj.previousNode)">
      <el-table-column
        v-for="preNode in descObj.previousNode" :key="preNode.colProp"
        fixed="left"
        :prop="preNode.colProp"
        :label="`${preNode.colLabel}(米)`"
        width="80"
      />
    </template>
    <template v-else-if="descObj.previousNode && !isArray(descObj.previousNode)">
      <el-table-column
        fixed="left"
        :prop="descObj.previousNode.colProp"
        :label="`${descObj.previousNode.colLabel}(米)`"
        width="80"
      />
    </template>

    <template v-if="descObj.currentNode">
      <el-table-column
        fixed="left"
        :prop="descObj.currentNode.colProp"
        :label="`${descObj.currentNode.colLabel}(米)`"
        width="80"
      />
    </template>

    <el-table-column prop="pd_id" label="状态" width="80">
      <template #default="{ row }">
        <span style="font-weight:bold;" :style="{color:row.pd_id >= descObj.currentPdId?'#95d475':'#E6A23C'}">{{ ddo.text("groupStatus", row.pd_id) }}</span>
      </template>
    </el-table-column>

    <el-table-column prop="plan_id" label="计划号" width="130" />
    <el-table-column prop="std_name" label="规格" />
    <el-table-column prop="color_name" label="花色" />
    <el-table-column prop="cus_name" label="客户" />

    <el-table-column prop="plan_type" label="产品类型" width="80">
      <template #default="{ row }">
        {{ ddo.text("prodTypes", row.plan_type) }}
      </template>
    </el-table-column>

    <el-table-column fixed="right" label="操作" width="210">
      <template #default="{ row }">
        <el-row>
        <el-button
          
          size="small"
          @click="openDetails(row)"
          >详情</el-button
        >

        <el-button
         style="margin-left:5px;"
          v-if="props.descObj.previousPdIds.some(item=>item == row.pd_id)"
          size="small"
          @click="openSave(row)"
          >录入产量</el-button
        >

        <el-button
         style="margin-left:5px;"
          v-if="props.descObj.previousPdIds.some(item=>item == row.pd_id)"
          type="danger"
          size="small"
          @click="execConfirm(row)"
          >确认</el-button
        >
        </el-row>
      </template>
    </el-table-column>
  </el-table>
  <el-pagination
    style="margin-top: 22px"
    small
    layout="sizes,prev, pager, next, jumper, ->, total"
    :total="page.total"
    v-model:page-size="pageSize"
    v-model:current-page="pageNum"
    :page-sizes="[1, 3, 5, 10, 15, 20, 30, 100]"
    @current-change="getPage"
    @size-change="getPage(1)"
  />

  <group-details ref="groupDetailsRef"></group-details>
</template>

<script setup >
import { ref, computed } from "vue";
import { useRouter, useRoute } from "vue-router";
import { tip, get, post, put, del, ddo, elConfirm } from "@/common";
import { ElMessageBox} from 'element-plus'
import { Expand, Fold, Search, ArrowDown } from "@element-plus/icons-vue";

const route = useRoute();
const elFormItemStyle = { margin: "0px 16px 15px 0px" };

const tableMaxHeight = computed(() => ddo.homeElCardBodyHeight - 200);

const queryMore = ref(false);

const props = defineProps({
  //年月列表
  yearMonthList: {
    type: Array,
    default() {
      return [];
    },
  },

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
        
        urlMark:'pretreat',
        

        previousPdIds: [1010],
        currentPdId: 1020,

        previousNode: {
          colLabel: "上一节点",
          colProp: "previousNode",
        },
        currentNode: {
          colLabel: "当前节点",
          colProp: "currentNode",
        },
      };
    },
  },
});

//判断对象是否为数组
const isArray = (obj)=>{
  return Object.prototype.toString.call(obj)==="[object Array]";
};

const statusList = computed(() => {
  return ddo.groupStatus.filter(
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

//使用独立 ref 解决 Element Plus 2.0.4 el-select v-model 与 reactive 的兼容问题
const pageNum = ref(1);
const pageSize = ref(5);
const group_id = ref("");
const date_start = ref("");
const date_end = ref("");
const group_cus = ref("");
const plan_id = ref("");
const plan_type = ref(null);
const group_std = ref("");
const group_color = ref("");
const group_num_start = ref(0);
const group_num_end = ref(0);
const per = ref("");
const pd_id = ref("");

// 组装查询对象用于 API 调用
const buildQuery = () => ({
  pageNum: pageNum.value,
  pageSize: pageSize.value,
  group_id: group_id.value,
  date_start: date_start.value,
  date_end: date_end.value,
  group_cus: group_cus.value,
  plan_id: plan_id.value,
  plan_type: plan_type.value,
  group_std: group_std.value,
  group_color: group_color.value,
  group_num_start: group_num_start.value,
  group_num_end: group_num_end.value,
  per: per.value,
  pd_id: pd_id.value,
  previousPdIds: props.descObj.previousPdIds.join(","),
});

// 便利访问对象用于标签系统（通过 getter/setter 代理到各 ref）
const query = new Proxy({}, {
  get(target, prop) {
    const refMap = { pageNum, pageSize, group_id, date_start, date_end, group_cus, plan_id, plan_type, group_std, group_color, group_num_start, group_num_end, per, pd_id };
    const r = refMap[prop];
    return r ? r.value : undefined;
  },
  set(target, prop, value) {
    const refMap = { pageNum, pageSize, group_id, date_start, date_end, group_cus, plan_id, plan_type, group_std, group_color, group_num_start, group_num_end, per, pd_id };
    const r = refMap[prop];
    if (r) { r.value = value; return true; }
    return false;
  }
});

//条件标签元数据
const getInfoName = (propVal, someList) => {
  const theItem = someList.value.find((item) => item.info_id == propVal);
  return theItem && theItem.info_name;
};
const queryTagMeta = [
  { range: false, desc: "组号", prop: "group_id" },
  { range: false, desc: "计划号", prop: "plan_id" },
  { range: true, desc: "投坯日期", start: "date_start", end: "date_end" },
  { range: false, desc: "操作人", prop: "per" },
  { range: false, desc: "状态", prop: "pd_id", getValue: (propVal) => ddo.text("groupStatus", propVal) },
  { range: false, desc: "产品客户", prop: "group_cus", getValue: (propVal) => getInfoName(propVal, cusList) },
  { range: false, desc: "产品规格", prop: "group_std", getValue: (propVal) => getInfoName(propVal, stdList) },
  { range: false, desc: "产品花色", prop: "group_color", getValue: (propVal) => getInfoName(propVal, colorList) },
  { range: true, desc: "分组产量", start: "group_num_start", end: "group_num_end" },
  { range: false, desc: "产品类型", prop: "plan_type", getValue: (propVal) => ddo.text("prodTypes", propVal) },
];

//已选择条件标签
const tags = computed(() => {
  const arr = [];
  queryTagMeta.forEach((meta) => {
    if (meta.range) {
      (query[meta.start] || query[meta.end]) &&
        arr.push({ ...meta, value: meta.getValue ? meta.getValue(query[meta.start], query[meta.end]) : `${query[meta.start]} ~ ${query[meta.end]}` });
    } else {
      (query[meta.prop] || query[meta.prop] === false) &&
        arr.push({ ...meta, value: meta.getValue ? meta.getValue(query[meta.prop]) : query[meta.prop] });
    }
  });
  return arr;
});

//删除条件标签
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
  pageNum.value = pageNo || 1;
  const q = buildQuery();
  get(`/process/${props.descObj.urlMark}`, q).then((result) => {
    page.value = result.data;
    pageNum.value = page.value.current;
    pageSize.value = page.value.pageSize;
  });
};

getPage(1);



//查看详情
import GroupDetails from "./common-group-details.vue";
const groupDetailsRef = ref();
const openDetails = (row) => {
  groupDetailsRef.value.open(row);
};

//确定下线产量
const execConfirm = (row) => {
  put(
    `/process/${props.descObj.urlMark}/done/${row.group_id}`,{},
    {title:'确认',message:'您确实要确认该下线产量吗？'}
   
  ).then((result) => {
    getPage(page.value.current);
    tip.success("确认成功！");
  });
};

//保存下线产量
const execSave = (row,num) => {
  put(
    `/process/${props.descObj.urlMark}/save/${row.group_id}/${num}`   
  ).then((result) => {
    getPage(page.value.current);
    tip.success("保存成功！");
  });
};

const openSave = (row)=>{
  ElMessageBox.prompt(`请输入${route.meta.navName}下线产量:`, '产量录入', {
    confirmButtonText: '保存',
    cancelButtonText: '取消',
    inputPattern:
      /0\.[1-9]|[1-9][0-9]*\.[1-9]|[1-9][0-9]*/,
    inputErrorMessage: '错误产量！',
  })
    .then(({ value }) => {
      execSave(row,value);
    })
    .catch(() => {
      
    })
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