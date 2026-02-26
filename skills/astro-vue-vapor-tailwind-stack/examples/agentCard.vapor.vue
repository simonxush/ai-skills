<script setup lang="ts">
import { useStore } from '@nanostores/vue';
import { skillsStore, toggleSkill, executeSkill } from '../stores/agentSkills';
import { computed } from 'vue';

// 接收来自 Astro 的静态参数
const { skillId } = defineProps<{
  skillId: string
}>();

// 绑定全局状态
const skills = useStore(skillsStore);
const skill = computed(() => skills.value[skillId]);

// 动态 Tailwind 类名计算
const statusColors = {
  idle: 'bg-gray-100 text-gray-500',
  running: 'bg-blue-100 text-blue-600 animate-pulse',
  success: 'bg-green-100 text-green-600',
  error: 'bg-red-100 text-red-600'
};
</script>

<template>
  <div v-if="skill" class="p-5 border rounded-xl bg-white shadow-sm transition-all hover:shadow-md flex flex-col gap-4">
    
    <div class="flex items-center justify-between">
      <div class="flex items-center gap-3">
        <span class="text-2xl">{{ skill.icon }}</span>
        <div>
          <h3 class="font-bold text-gray-900">{{ skill.name }}</h3>
          <p class="text-xs text-gray-500">{{ skill.description }}</p>
        </div>
      </div>
      
      <button 
        @click="toggleSkill(skillId)"
        :class="[
          'relative inline-flex h-6 w-11 items-center rounded-full transition-colors',
          skill.enabled ? 'bg-black' : 'bg-gray-200'
        ]"
      >
        <span 
          :class="[
            'inline-block h-4 w-4 transform rounded-full bg-white transition-transform',
            skill.enabled ? 'translate-x-6' : 'translate-x-1'
          ]"
        />
      </button>
    </div>

    <div class="pt-4 border-t flex items-center justify-between">
      <button 
        @click="executeSkill(skillId)"
        :disabled="!skill.enabled || skill.status === 'running'"
        class="text-sm px-4 py-2 bg-gray-900 text-white rounded-lg disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-800 transition-colors"
      >
        {{ skill.status === 'running' ? '执行中...' : '测试技能' }}
      </button>

      <div 
        v-if="skill.status !== 'idle' || skill.lastOutput"
        :class="['text-xs px-2 py-1 rounded-md max-w-[200px] truncate', statusColors[skill.status]]"
        :title="skill.lastOutput"
      >
        {{ skill.lastOutput || skill.status }}
      </div>
    </div>
  </div>
</template>