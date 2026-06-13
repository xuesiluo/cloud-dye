<template>
  <div class="login">
    <el-card class="box-card" shadow="always">
      <div
        style="
          padding: 40px 0px 60px 0px;
          text-align: center;
          color: #409eff;
          font-size: 50px;
          font-weight: bold;
          letter-spacing: 3px;
        "
      >
        云染数据<br />生产过程信息系统
      </div>
      <el-form
        ref="loginForm"
        size="large"
        label-position="right"
        label-width="60px"
        :model="loginUser"
        :rules="rules"
        style="width: 360px; margin: 0px auto"
      >
        <el-form-item label="账号" prop="u_id">
          <el-input v-model="loginUser.u_id"></el-input>
        </el-form-item>
        <el-form-item label="密码" prop="u_id">
          <el-input v-model="loginUser.u_pwd" type="password" show-password ></el-input>
        </el-form-item>
      </el-form>
      <div style="text-align: right; width: 360px; margin: 40px auto 0px">
        <el-button
          @click="login"
          type="primary"
          size="large"
          style="width: 300px"
          >登录</el-button
        >
      </div>
    </el-card>
  </div>
</template>

<script setup>
import { reactive, ref } from "vue";
import { useRouter } from "vue-router";
import { post, tip, setLocalToken } from "@/common";

const loginForm = ref();

const router = useRouter(); //获取路由器

const loginUser = reactive({ u_id: "", u_pwd: "" });

const rules = reactive({
  u_id: [
    {
      required: true,
      message: "请输入账号！",
      trigger: "blur",
    },
  ],
  u_pwd: [
    {
      required: true,
      message: "请输入密码！",
      trigger: "blur",
    },
  ],
});

const login = () => {
  loginForm.value.validate((valid) => {
    if (valid) {
      //向服务端发出post请求
      post("/security/login", loginUser).then((result) => {
        //从回送结果中取出令牌，并将令牌存于客户端
        setLocalToken(result.data);
        tip.success("登录成功！");
        router.push({ path: "/home" });
      });
    } else {
      tip.error("数据格式错误！");
    }
  });
};
</script>


<style scoped>
.login {
  background-image: url("/sign-bg.jpeg");

  position: fixed;
  top: 0px;
  bottom: 0px;
  left: 0px;
  right: 0px;

  display: flex;
  justify-content: center;
  align-items: center;
}
.box-card {
  width: 800px;
  height: 600px;
  opacity: 0.92;
  /* display:flex;
  flex-direction: column;
  align-items: center; */
}
</style>
