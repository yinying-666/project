<template>
  <div class="express-box">
    <el-card title="快递入库管理">
      <el-form :model="expressForm" label-width="100px">
        <el-form-item label="用户手机号">
          <el-input v-model="expressForm.phone" placeholder="请输入手机号"></el-input>
        </el-form-item>
        <el-form-item label="快递单号">
          <el-input v-model="expressForm.expressNo" placeholder="请输入快递单号"></el-input>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="submitIn">确认入库</el-button>
        </el-form-item>
      </el-form>
    </el-card>

    <el-card title="快递出库核销" style="margin-top: 20px;">
      <el-input v-model="takeCode" placeholder="输入取件码核销">
        <template #append>
          <el-button type="success" @click="submitOut">确认出库</el-button>
        </template>
      </el-input>
    </el-card>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import axios from 'axios'
import { ElMessage } from 'element-plus'

const expressForm = ref({
  phone: '',
  expressNo: ''
})

const takeCode = ref('')

const submitIn = async () => {
  let res = await axios.post('/api/express/in', expressForm.value)
  if (res.data.code === 200) {
    ElMessage.success(`入库成功！取件码: ${res.data.takeCode}`)
    expressForm.value = { phone: '', expressNo: '' }
  } else {
    ElMessage.error(res.data.msg)
  }
}

const submitOut = async () => {
  let res = await axios.put(`/api/express/out/${takeCode.value}`)
  if (res.data.code === 200) {
    ElMessage.success('出库核销成功')
    takeCode.value = ''
  } else {
    ElMessage.error(res.data.msg)
  }
}
</script>

<style scoped>
.express-box {
  padding: 40px;
  max-width: 600px;
  margin: 0 auto;
}
</style>
