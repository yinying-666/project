import { createRouter, createWebHistory } from 'vue-router'
import ExpressOperate from '../views/ExpressOperate.vue'

const routes = [
  {
    path: '/',
    name: 'ExpressOperate',
    component: ExpressOperate
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

export default router
