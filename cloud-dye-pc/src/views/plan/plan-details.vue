<template>
  <el-drawer
    v-model="visible"
    :title="`生产计划详情`"
    direction="rtl"
    :before-close="handleClose"
  >
    <div class="plan-details-item">
      <div style="font-size:26px;font-weight:bold;">
      No.{{record.plan_id}}<span :style="{color:record.plan_status?'#529b2e':'#606266'}">【{{record.plan_status?'已下达':'未下达'}}】</span>
      </div>
    </div>
    <div class="plan-details-item">
      <label>计划月份：</label><span>{{record.plan_month}}</span>
    </div>
    <div class="plan-details-item">
      <label>产品类型：</label><span>{{ddo.text('prodTypes',record.plan_type)}}</span>
    </div>
    <div class="plan-details-item">
      <label>产品客户：</label><span>{{record.cus_name}}</span>
    </div>
    <div class="plan-details-item">
      <label>产品规格：</label><span>{{record.std_name}}</span>
    </div>
    <div class="plan-details-item">
      <label>产品花色：</label><span>{{record.color_name}}</span>
    </div>
    <div class="plan-details-item">
      <label>计划产量：</label><span>{{record.plan_num}}米</span>
    </div>
    <div class="plan-details-item">
      <label>生产序号：</label><span>{{record.plan_xh}}</span>
    </div>
    <div class="plan-details-item">
      <label>下达时间：</label><span>{{record.plan_date}}</span>
    </div>
    <div class="plan-details-item">
      <label>下达人：</label><span>{{record.plan_person}}</span>
    </div>
  </el-drawer>
</template>

<script setup >
import { reactive, ref ,computed} from "vue";
import { tip, get, post, put, del, ddo,elConfirm } from "@/common";





const visible = ref(false);
const open = (item) => {
  record.value = item;
  visible.value = true;
};
const handleClose = (done) => {
  done();
};

const record = ref({});



const emit = defineEmits(["ok"]); 
const exec = ()=>{
    put('/plan/manager',form,{title:'提示',message:'您确定更新该计划吗？'}).then(result=>{
        emit('ok');
        visible.value = false;
        tip.success('更新成功！');
    });
};

defineExpose({ open });
</script>

<style scoped>
.plan-details-item{
  padding:15px 15px;
  border-bottom:1px dashed #DDDDDD;
  margin: 0px 10px;
  font-size:18px;
  display: flex;
  justify-content:space-between;
  color:#606266;
}
.plan-details-item>lable{
  width:200px;

}
</style>