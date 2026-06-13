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
    size="small"
    :inline="true"
    :model="query"
    label-width="40px"
    style="margin-bottom: 10px; position: relative; z-index: 100"
  >
    <el-row>
      <el-form-item label="状态" style="width: 120px" :style="elFormItemStyle">
        <el-select style="width: 180px" v-model="query.pd_id" @change="getPage(1)">
          <el-option label="全部" value=""></el-option>
          <el-option
            :label="item.label"
            :value="item.value"
            v-for="item in ddo.groupStatus"
            :key="item.value"
          ></el-option>
        </el-select>
      </el-form-item>
      <el-form-item label="组号" style="width: 200px" :style="elFormItemStyle">
        <el-input v-model="query.group_id"></el-input>
      </el-form-item>

      <el-form-item
        label-width="52px"
        label="计划号"
        style="width: 160px"
        :style="elFormItemStyle"
      >
        <el-input v-model="query.plan_id"></el-input>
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
            <el-select style="width: 180px" v-model="query.group_cus" @change="getPage(1)">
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
            label="类型"
            style="width: 120px"
            :style="elFormItemStyle"
          >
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

          <el-form-item
            label-width="52px"
            label="操作人"
            style="width: 130px"
            :style="elFormItemStyle"
          >
            <el-input v-model="query.per"></el-input>
          </el-form-item>
        </el-row>

        <el-row>
          <el-form-item
            label="规格"
            style="width: 230px"
            :style="elFormItemStyle"
          >
            <el-select style="width: 180px" v-model="query.group_std" @change="getPage(1)">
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
            <el-select style="width: 180px" v-model="query.group_color" @change="getPage(1)">
              <el-option label="全部" value=""></el-option>
              <el-option
                :label="item.info_name"
                :value="item.info_id"
                v-for="item in colorList"
                :key="item.info_id"
              ></el-option>
            </el-select>
          </el-form-item>

          <el-form-item
            label="日期"
            style="width: 300px"
            :style="elFormItemStyle"
          >
            <el-col :span="11">
              <el-form-item style="width: 120px">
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
              <el-form-item style="width: 120px">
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
            label="产量"
            style="width: 280px"
            :style="elFormItemStyle"
          >
            <el-col :span="11">
              <el-form-item style="width: 110px">
                <el-input-number
                  v-model="query.group_num_start"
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
                  v-model="query.group_num_end"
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
    size="small"
    style="width: 100%; flex: auto"
  >
    <el-table-column fixed="left" prop="group_id" label="组号" width="160" />
    <el-table-column
      fixed="left"
      prop="group_num"
      label="投坯量(米)"
      width="80"
    />

    <el-table-column prop="pd_id" label="状态" width="80">
      <template #default="{ row }">
        {{ ddo.text('groupStatus',row.pd_id) }}
      </template>
    </el-table-column>

    <el-table-column prop="plan_id" label="计划号" width="110" />
    <el-table-column prop="std_name" label="规格" />
    <el-table-column prop="color_name" label="花色" />
    <el-table-column prop="cus_name" label="客户" />

    <el-table-column prop="plan_type" label="产品类型" width="80">
      <template #default="{ row }">
        {{ ddo.text("prodTypes", row.plan_type) }}
      </template>
    </el-table-column>

    <el-table-column fixed="right" label="操作" width="60">
      <template #default="{ row }">
        <el-dropdown size="small" @command="handleCommand($event,row)">
          <span style="font-size:13px;">
            操作
            <el-icon>
              <arrow-down />
            </el-icon>
          </span>
          <template #dropdown>
            <el-dropdown-menu>
              <el-dropdown-item command="delete" v-if="row.pd_id==1000" >删除</el-dropdown-item>
              <el-dropdown-item command="doGroup" v-if="row.pd_id==1000" >确定</el-dropdown-item>
              <el-dropdown-item command="details" >详情</el-dropdown-item>
            </el-dropdown-menu>
          </template>
        </el-dropdown>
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
  { range: false, desc: "组号", prop: "group_id" },
  { range: false, desc: "计划号", prop: "plan_id" },
  {
    range: true,
    desc: "投坯日期",
    start: "date_start",
    end: "date_end",
  },
  { range: false, desc: "操作人", prop: "per" },
  {
    range: false,
    desc: "状态",
    prop: "pd_id",
    getValue: (propVal) => ddo.text('groupStatus',propVal),
  },
  {
    range: false,
    desc: "产品客户",
    prop: "group_cus",
    getValue: (propVal) => getInfoName(propVal, cusList),
  },
  {
    range: false,
    desc: "产品规格",
    prop: "group_std",
    getValue: (propVal) => getInfoName(propVal, stdList),
  },
  {
    range: false,
    desc: "产品花色",
    prop: "group_color",
    getValue: (propVal) => getInfoName(propVal, colorList),
  },
  {
    range: true,
    desc: "分组产量",
    start: "group_num_start",
    end: "group_num_end",
  },
  {
    range: false,
    desc: "产品类型",
    prop: "plan_type",
    getValue: (propVal) => ddo.text("prodTypes", propVal),
  },
];

//以选择条件标签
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
  get("/process/group", query).then((result) => {
    page.value = result.data;
    query.pageNum = page.value.current;
    query.pageSize = page.value.pageSize;
  });
};

getPage(1);


//删除
const execDel = (id) => {
  elConfirm("提示", "您确定删除该分组吗？").then(() => {
    del(`/process/group/${id}`).then((result) => {
      getPage(page.value.current);
      tip.success("删除分组成功！");
    });
  });
};

//查看详情
import GroupDetails from "./group-details.vue";
const groupDetailsRef = ref();
const openDetails = (row) => {
  groupDetailsRef.value.open(row);
};

//确定投坯分组
const execConfirm = (row) => {
  put(
    `/process/group/done/${row.group_id}`,
    {},
    { title: "提示", message: "您确定该投坯分组吗？" }
  ).then((result) => {
    getPage(page.value.current);
    tip.success("确定投坯分组成功！");
  });
};

const handleCommand = (command,row) => {
  
  switch(command){
    case 'delete':
      execDel(row.group_id);
      break;
    case 'details':
      openDetails(row);
      break;
    case 'doGroup':
      execConfirm(row);
      break;

  }
}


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