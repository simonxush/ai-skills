import { atom, map } from 'nanostores';

export type SkillStatus = 'idle' | 'running' | 'success' | 'error';

export interface AgentSkill {
  id: string;
  name: string;
  description: string;
  icon: string;
  enabled: boolean;
  status: SkillStatus;
  lastOutput?: string;
}

// 初始化技能列表地图
export const skillsStore = map<Record<string, AgentSkill>>({
  'web_search': {
    id: 'web_search',
    name: '联网搜索',
    description: '允许 Agent 实时检索互联网信息',
    icon: '🌐',
    enabled: true,
    status: 'idle',
  },
  'code_execution': {
    id: 'code_execution',
    name: '代码沙箱',
    description: '在安全环境中执行 Python/Node.js 代码',
    icon: '💻',
    enabled: false,
    status: 'idle',
  }
});

// 模拟触发 Agent 技能执行
export async function executeSkill(id: string) {
  const skill = skillsStore.get()[id];
  if (!skill || !skill.enabled || skill.status === 'running') return;

  // 更新状态为运行中
  skillsStore.setKey(id, { ...skill, status: 'running', lastOutput: '初始化环境...' });

  // 模拟流式输出 (这里最能体现 Vapor Mode 的性能优势)
  await new Promise(r => setTimeout(r, 600));
  skillsStore.setKey(id, { ...skill, status: 'running', lastOutput: '正在连接工具调用接口...' });
  
  await new Promise(r => setTimeout(r, 1000));
  skillsStore.setKey(id, { ...skill, status: 'success', lastOutput: '执行完毕：已获取最新数据。' });
  
  // 3秒后恢复空闲状态
  setTimeout(() => {
    skillsStore.setKey(id, { ...skillsStore.get()[id], status: 'idle', lastOutput: '' });
  }, 3000);
}

// 切换技能启用/禁用状态
export function toggleSkill(id: string) {
  const skill = skillsStore.get()[id];
  if (skill) {
    skillsStore.setKey(id, { ...skill, enabled: !skill.enabled });
  }
}