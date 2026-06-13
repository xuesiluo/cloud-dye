<template>
  <el-dialog
    v-model="visible"
    title="修改用户信息"
    width="45%"
    :before-close="handleClose"
  >
    <el-form :model="form" label-width="120px" style="width:88%;" >
      <el-form-item label="账号">
        <el-input v-model="form.u_id"></el-input>
      </el-form-item>
      <el-form-item label="姓名">
        <el-input v-model="form.u_name"></el-input>
      </el-form-item>
    </el-form>

    <template #footer>
      <span class="dialog-footer">
        <el-button @click="visible = false">关闭</el-button>
        <el-button type="primary" @click="exec">确定</el-button>
      </span>
    </template>
  </el-dialog>
</template>

<script setup >
import { reactive, ref  } from "vue";
import { tip, get, post, put, del, ddo } from "@/common";

const visible = ref(false);
const open = (item) => {
  form.u_id = item.u_id;
  form.u_name = item.u_name;
  visible.value = true;
};
const handleClose = (done) => {
  done();
};

const form = reactive({
  u_id: "",
  u_name: "",
});

const emit = defineEmits(["ok"]); 
const exec = ()=>{
    put('/security/user',form,{title:'提示',message:'您确定更新用户信息吗？'}).then(result=>{
        emit('ok');
        visible.value = false;
        tip.success('更新成功！');
    });
};

defineExpose({ open });
</script>

<style>
</style>