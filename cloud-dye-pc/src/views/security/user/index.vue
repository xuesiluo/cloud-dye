<template>
  
  <!-- <el-card> -->
    <!-- 
    <template #header>
      <div
        style="
          text-align: left;
          font-weight: bold;
          display: flex;
          justify-content: space-between;
        "
      >
        <span>用户信息</span>
      </div>
    </template> 
    -->

    
    <el-form :inline="true" :model="query" style="margin-bottom:10px;">
      <el-form-item label="状态">
        <el-select v-model="query.u_status" @change="getPage(1)" style="width: 200px">
          <el-option label="全部" value=""></el-option>
          <el-option
            :label="item.label"
            :value="item.value"
            v-for="item in ddo.dataStatus"
            :key="item.value"
          ></el-option>
        </el-select>
      </el-form-item>
      <el-form-item label="账号">
        <el-input v-model="query.u_id"></el-input>
      </el-form-item>
      <el-form-item label="姓名">
        <el-input v-model="query.u_name"></el-input>
      </el-form-item>

      <el-form-item>
        <el-button type="primary" @click="getPage(1)">查询</el-button>
        <el-button type="primary" @click="openAdd">新增</el-button>
        <el-button type="primary" @click="execMultiDel">删除</el-button>
      </el-form-item>
    </el-form>
  


    <el-table
      :data="page.list"
      :stripe="true"
      :fit="true"   
      :max-height="tableMaxHeight"    
      style="width: 100%;flex:auto;"
      @selection-change="handleSelectionChange"
    >
      <el-table-column type="selection" width="55" />
      <el-table-column prop="u_id" label="账号" />
      <el-table-column prop="u_name" label="姓名" />
      <el-table-column prop="u_status" label="状态">
        <template #default="{ row }">
          <span
            :style="{
              color: ddo.dataStatusColorMap[row.u_status],
              fontWeight: 'bold',
            }"
            >{{ ddo.text("dataStatus", row.u_status) }}</span
          >
        </template>
      </el-table-column>
      <el-table-column fixed="right" label="操作" width="200">
        <template #default="{ row }">
          <el-button
            v-if="row.u_status == '00'"
            size="small"
            @click="openEdit(row)"
            >编辑</el-button
          >
          <el-button
            v-if="row.u_status == '00'"
            size="small"
            type="danger"
            @click="execDel(row)"
            >删除</el-button
          >
          <el-button
            v-if="row.u_status == '77'"
            size="small"
            type="danger"
            @click="execDel(row)"
            >逻辑删除</el-button
          >
          <el-button
            v-if="row.u_status == '00'"
            size="small"
            type="primary"
            @click="changeStatus(row)"
            >确定</el-button
          >
          <el-button
            v-if="row.u_status == '22' || row.u_status == '77'"
            size="small"
            type="success"
            @click="changeStatus(row)"
            >启用</el-button
          >
          <el-button
            v-if="row.u_status == '55'"
            size="small"
            type="danger"
            @click="changeStatus(row)"
            >禁用</el-button
          >

          <el-button
            v-if="row.u_status == '22' || row.u_status == '55' || row.u_status == '77'"
            size="small"
            type="primary"
            @click="openRole(row)"
            >角色</el-button>
            
        </template>
      </el-table-column>
    </el-table>
    <el-pagination
      style="margin-top: 22px"
      layout="sizes,prev, pager, next, jumper, ->, total"
      :total="page.total"
      v-model:page-size="query.pageSize"
      v-model:current-page="query.pageNum"
      :page-sizes="[1, 3, 5, 10, 15, 20, 30, 100]"
      @current-change="getPage"
      @size-change="getPage(1)"
    />
  <!-- </el-card> -->

  <!-- 新增 -->
  <user-add ref="userAddRef" @ok="getPage(page.last + 1)"></user-add>

  <!-- 修改 -->
  <user-upd ref="userUpdRef" @ok="getPage(page.current)"></user-upd>

  <!-- 角色 -->
  <user-role ref="userRoleRef"></user-role>

</template>

<script setup >
import { ref, reactive,computed , nextTick } from "vue";
import { useRouter, useRoute } from "vue-router";
import { tip, get, post, put, del, ddo, elConfirm } from "@/common";

const tableMaxHeight = computed(()=>ddo.windowInnerHeight-325);

//多选处理
const multipleSelection = ref([]);
const handleSelectionChange = (selection) => {
  multipleSelection.value = selection;
};

//获取列表数据
const query = reactive({
  pageNum: 1,
  pageSize: 5,
  u_id: "",
  u_name: "",
  u_status: "",
});
const page = ref({ total: 0 });

const getPage = (pageNo) => {
  query.pageNum = pageNo || 1;
  get("/security/user", query).then((result) => {
    page.value = result.data;
    query.pageNum = page.value.current;
    query.pageSize = page.value.pageSize;
  });
};

getPage(1);

//新增
import UserAdd from "./user-add.vue";
const userAddRef = ref();
const openAdd = () => {
  userAddRef.value.open();
};

//修改
import UserUpd from "./user-upd.vue";
const userUpdRef = ref();
const openEdit = (row) => {
  userUpdRef.value.open(row);
};

//删除
const execDel = (row) => {
  elConfirm("提示", "您确定删除该条员工信息吗？").then(() => {
    del(`/security/user/${row.u_id}`).then((result) => {
      getPage(page.value.current);
      tip.success("删除员工信息成功！");
    });
  });
};

const execMultiDel = () => {
  if (multipleSelection.value.length == 0) {
    tip.error("请选择员工数据！");
    return;
  }
  elConfirm("提示", "您确定删除选中的员工信息吗？").then(() => {
    const ids = [];
    multipleSelection.value.forEach((row) => ids.push(row.u_id));
    del(`/security/user`, ids).then((result) => {
      getPage(page.value.current);
      tip.success("删除员工信息成功！");
    });
  });
};

//改变状态
const changeStatus = (row) => {
  put(
    `/security/user/${row.u_id}/${row.u_status}`,
    {},
    { title: "提示", message: "您确定更新用户状态吗？" }
  ).then((result) => {
    tip.success(result.message);
    getPage(page.value.current);
  });
};

//角色
import UserRole from "./user-role.vue";
const userRoleRef = ref();
const openRole = (row) => {
  userRoleRef.value.open(row);
};


</script>

<style scoped>
.x {
}
</style>