<template>
  <store-group :descObj="descObj"  :infoList="infoList" ref="storeGroupRef" ></store-group>
</template>

<script setup >
import { ref, reactive, onMounted, computed, watch } from "vue";
import { useRouter, useRoute } from "vue-router";
import { tip, get, post, put, del, ddo, elConfirm } from "@/common";


const descObj = {

        urlMark:'store',
        markName:'入库',

        previousPdIds: [3010],
        currentPdId: 3020,
      };

import StoreGroup from '../store-group.vue';
const storeGroupRef = ref();


//获取基础信息
const infoList = ref([]);
const getInfoList = () => {
  get("/plan/manager/info").then((result) => {
    infoList.value = result.data;
  });
};
getInfoList();

const refreshData = ()=>{
  storeGroupRef.value.refresh();
}
</script>

<style scoped >

</style>