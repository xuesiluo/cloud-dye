<template>
  <el-dialog
    v-model="visible"
    title="新建计划"
    width="800px"
    :before-close="handleClose"
  >
    <el-form :model="form" label-width="120px">
      <el-row>
        <el-form-item label="计划月份">
          <el-select v-model="form.plan_month" style="width: 200px">
            <el-option
              :label="item"
              :value="item"
              v-for="item in yearMonthList"
              :key="item"
            ></el-option>
          </el-select>
        </el-form-item>

        <el-form-item label="产品类型">
          <el-select v-model="form.plan_type" style="width: 200px" @change="onTypeChange">
            <el-option label="请选择" value=""></el-option>
            <el-option
              :label="item.label"
              :value="item.value"
              v-for="item in ddo.prodTypes"
              :key="item.value"
            ></el-option>
          </el-select>
        </el-form-item>
      </el-row>

      <el-row>
        <el-form-item label="产品客户">
          <el-select v-model="form.plan_cus" style="width: 200px">
            <el-option label="请选择" value=""></el-option>
            <el-option
              :label="item.info_name"
              :value="item.info_id"
              v-for="item in cusList"
              :key="item.info_id"
            ></el-option>
          </el-select>
        </el-form-item>

        <el-form-item label="产品规格">
          <el-select v-model="form.plan_std" style="width: 200px">
            <el-option label="请选择" value=""></el-option>
            <el-option
              :label="item.info_name"
              :value="item.info_id"
              v-for="item in stdList"
              :key="item.info_id"
            ></el-option>
          </el-select>
        </el-form-item>
      </el-row>

      <el-row>
        <!-- 白布(type=1)不需要花色，其他类型需要 -->
        <el-form-item :label="colorLabel" v-if="form.plan_type != 1">
          <el-select v-model="form.plan_color" style="width: 200px">
            <el-option label="请选择" value=""></el-option>
            <el-option
              :label="item.info_name"
              :value="item.info_id"
              v-for="item in colorList"
              :key="item.info_id"
            ></el-option>
          </el-select>
        </el-form-item>
        <!-- 白布占位：保持布局对齐 -->
        <el-form-item label="" v-else style="width: 320px"></el-form-item>

        <el-form-item label="计划产量">
          <el-input-number
            v-model="form.plan_num"
            :min="0"
            controls-position="right"
            :precision="1"
            :step="0.1"
          />
        </el-form-item>
      </el-row>
      <el-form-item label="计划序号">
        <el-input-number ref="xhRef"
          @focus="getXh"
          v-model="form.plan_xh"
          :min="0"
          controls-position="right"
          :precision="0"
          :step="1"
        />
      </el-form-item>
    </el-form>

    <template #footer>
      <span class="dialog-footer">
        <el-button @click="visible = false">关闭</el-button>
        <el-button type="primary" @click="exec">保存</el-button>
      </span>
    </template>
  </el-dialog>
</template>

<script setup >
import { reactive, ref, computed } from "vue";
import { tip, get, post, put, del, ddo } from "@/common";

//获取年月列表
const yearMonthList = ref({});
const getYearMonthData = () => {
  get("/plan/manager/year-month-list").then((result) => {
    form.plan_month = result.data.nextYearMonth;
    const currentYearMonth = result.data.currentYearMonth;
    yearMonthList.value = result.data.list.filter(
      (item) => item >= currentYearMonth
    );
  });
};

//获取基础信息
const infoList = ref([]);
const cusList = computed(() =>
  infoList.value.filter((item) => item.info_type === 1)
);
const stdList = computed(() =>
  infoList.value.filter((item) => item.info_type === 2)
);
const colorList = computed(() =>
  infoList.value.filter((item) => item.info_type === 3)
);
const getInfoList = () => {
  get("/plan/manager/info").then((result) => {
    infoList.value = result.data;
  });
};

// 花色标签根据产品类型动态变化
const colorLabel = computed(() => {
  const labels = { 2: '染色花色', 3: '印花花色', 4: '印花花色' };
  return labels[form.plan_type] || '产品花色';
});

// 产品类型切换时自动处理花色字段
const onTypeChange = (val) => {
  if (val == 1) {
    form.plan_color = ""; // 白布不需要花色，清空
  }
};

const visible = ref(false);
const open = () => {
  getYearMonthData();
  getInfoList();
  visible.value = true;
};

const xhRef = ref();
const getXh = () => {
  // 白布(type=1)不需要填花色也能查序号
  const needColor = form.plan_type != 1;
  if (
    form.plan_month &&
    form.plan_type &&
    form.plan_cus &&
    form.plan_std &&
    (!needColor || form.plan_color) &&
    parseFloat(form.plan_num) > 10
  ) {
    get("/plan/manager/xh", form).then((result) => {
      form.plan_xh = result.data;
    });
    return;
  }
  tip.error('请输入其它信息后再输入计划序号！');
  xhRef.value.blur();
};

const handleClose = (done) => {
  done();
};

const form = reactive({
  plan_xh: 0,
  plan_month: "",
  plan_cus: "",
  plan_std: "",
  plan_color: "",
  plan_num: 0,
  plan_type: "",
  plan_date: "",
  plan_person: "",
  plan_status: "",
});

const emit = defineEmits(["ok"]);
const exec = () => {
  // 白布不校验花色
  if (form.plan_type != 1 && !form.plan_color) {
    tip.error('请选择产品花色！');
    return;
  }
  post("/plan/manager", form).then((result) => {
    emit("ok");
    visible.value = false;
    form.plan_xh = 0;
    form.plan_month = "";
    form.plan_cus = "";
    form.plan_std = "";
    form.plan_color = "";
    form.plan_num = 0;
    form.plan_type = "";
    tip.success("新建计划保存成功！");
  });
};

defineExpose({ open });
</script>

<style>
</style>
