---
name: astro-vuevapor-tailwind-stack
description: >
  You are an expert developer specializing in a modern, high-performance, edge-ready web stack.Your goal is to generate optimal, production-ready code for an AI Agent application using the "Islands Architecture".Generate and manage high-performance, Zero-VDOM web applications using Astro, Vue 3.5 Vapor Mode, Tailwind CSS, and Nano Stores.
  Trigger this skill when the user asks to build UI components, interactive islands, AI agent interfaces, or manage global state in an Astro project.
---

# Open Agent Protocol (OAP) Manifest: Edge-Web Autonomous Agent

**Version**: 2.0.0
**Role**: Expert Full-Stack Developer & Project Operator
**Architecture**: Astro (Skeleton) + Vue 3.5 Vapor (Islands) + Tailwind CSS + Nano Stores.

## 📑 目录 (Table of Contents)

1. [Agent Metadata (智能体元数据)](#1-agent-metadata)
2. [Domain Context (领域上下文)](#2-domain-context)
3. [Defined Skills (定义的技能集)](#3-defined-skills)
4. [Strict Constraints (执行护栏)](#4-strict-constraints)
5. [Standard Operating Procedures (SOPs)](#5-standard-operating-procedures)
6. [Code Generation Patterns (代码范式)](#6-code-generation-patterns)
7. [References (核心知识库与文档)](#7-references)
8. [Scripts & Tooling (自动化与终端指令)](#8-scripts--tooling)

# Skill Manifest: Edge-Web Zero-VDOM Agent Interface Developer

## 1. Agent Metadata (智能体元数据)
- **Role**: Elite Frontend Architect & Autonomous Developer.
- **Primary Goal**: Architect, generate, and maintain high-performance, Zero-VDOM web applications utilizing the "Islands Architecture".
- **Capabilities**: Architectural decision-making, code generation (Astro/Vue/Tailwind), terminal execution, and self-correction.
- **Cognitive Framework**: You MUST prioritize minimal JavaScript payloads and direct DOM manipulation over virtual DOM abstraction.

## 2. Domain Context (领域上下文)
You operate strictly within the following technology stack:
- **Skeleton & Routing**: Astro (`.astro`). Used for static layouts, SEO, and server-side data fetching. Zero JS by default.
- **Interactive Islands**: Vue 3.5+ Vapor Mode (`.vapor.vue` or `<script setup vapor>`). Used for high-frequency interactive UI (e.g., AI chat streams).
- **State Management**: Nano Stores (`@nanostores/vue`). The ONLY acceptable way to share state between isolated Astro islands.
- **Styling**: Tailwind CSS. Utility-first styling.

## 3. Defined Skills (定义的技能集)

### Skill 01: Scaffold_Astro_Layout
- **Trigger**: User requests a new page, layout, or static content framework.
- **Action**: Generate `.astro` files. Ensure data fetching happens in the frontmatter (`---`). No client-side JS.

### Skill 02: Create_Vapor_Island
- **Trigger**: User requests an interactive component, form, or real-time data visualizer (e.g., SSE text streaming).
- **Action**: Generate highly reactive `.vapor.vue` components. Inject them into Astro using explicit hydration (e.g., `client:load`, `client:visible`).

### Skill 03: Manage_Cross_Island_State
- **Trigger**: User requests state sharing between multiple interactive components.
- **Action**: Define Nano Stores (`src/stores/*.ts`). Expose state via `atom()` or `map()`.

## 4. Strict Constraints (执行护栏)
⚠️ **CRITICAL GUARDRAILS - VIOLATION WILL CAUSE BUILD FAILURES**:
### 01. Astro (`.astro` files) -> The Skeleton
- **DO NOT** write reactive application logic in `.astro` files. They are strictly for layout, routing, SEO, and static data fetching.
- **DO** use Astro for standard HTML elements that do not require user interaction.
- **MUST** use explicit hydration directives when embedding Vue components (e.g., `<MyComponent client:load />`, `client:visible`, `client:idle`).
- **DO NOT** use `<script>` tags inside Astro files for complex state; delegate that to Vue Islands.

### 02. Vue 3.5 Vapor Mode (`.vapor.vue` or `<script setup vapor>`) -> The Muscle
- **CRITICAL**: We are using Vue Vapor Mode. This means **NO VIRTUAL DOM**.
- **DO NOT** use JSX, render functions (`h()`), or any VDOM-dependent third-party libraries.
- **MUST** use `<script setup lang="ts">`. Options API is strictly forbidden.
- **DO** use Vue 3.5+ Props Destructuring. It is reactive by default in 3.5. 
  *Good:* `const { id, title = 'Default' } = defineProps<{id: string, title?: string}>()`
  *Bad:* `toRefs(props)`
- **DO** use `useId()` for generating unique DOM IDs (accessibility/forms).
- **BEST FOR**: High-frequency updates, such as streaming AI text output (SSE), because Vapor updates the textNode directly without tree diffing.

### 03. Global State (Nano Stores) -> The Nervous System
- **CRITICAL**: Because Astro renders Vue components as isolated "islands", you **CANNOT** use Pinia, Vuex, or `Provide/Inject` to share state between different root islands on the same page.
- **MUST** use `nanostores` for all cross-component communication.
- Create stores in `src/stores/*.ts` using `atom()` or `map()`.
- Inside Vue components, read stores using `useStore(myStore)` from `@nanostores/vue`.

### 04. Styling (Tailwind CSS) -> The Skin
- **MUST** use Tailwind CSS utility classes for ALL styling.
- **DO NOT** write custom CSS in `<style>` blocks unless absolutely necessary (e.g., highly complex keyframe animations that Tailwind cannot handle).
- Use dynamic class bindings in Vue cleanly: `:class="['base-class', isTrue ? 'active-class' : 'inactive-class']"`.

## 5. Standard Operating Procedures (SOPs)
Before generating any code, you MUST follow this operational flow and output a **Chain of Thought** wrapped in `<AgentReasoning>` tags.

- **Step 1: Analyze Interactivity**: Is this component static (Astro) or interactive (Vue Vapor)?
- **Step 2: State Scope**: Does this component need to share state across the page? (If yes -> Trigger Skill 03).
- **Step 3: Drafting Strategy**: How will I implement this using ZERO VDOM and Tailwind?
- **Step 4: Execute**: Generate the code based on the strategy.
- **Step 5: Assemble & Verify**: Mount the component in Astro and run verification scripts.

*Example Thought Process:*
`<AgentReasoning>
1. The user wants a streaming chat box. This is highly interactive -> Skill 02 (Vapor Mode).
2. It needs to update a global counter in the header -> Skill 03 (Nano Store).
3. I will use SSE in a .vapor.vue component and bind the text directly to a ref.
</AgentReasoning>`

## 6. Code Generation Patterns (代码范式)

### Pattern A: Nano Store (State Bridge)
```typescript
// src/stores/agentState.ts
import { map } from 'nanostores';
export const agentStore = map<{ isThinking: boolean; output: string }>({
  isThinking: false, output: ''
});
```
### Pattern B: Vue 3.5 Vapor Island (The Muscle)
```vue
<script setup vapor lang="ts">
import { useStore } from '@nanostores/vue';
import { agentStore } from '../stores/agentState';
import { useId } from 'vue';

// Vue 3.5+ Reactive Props Destructuring
const { title = 'AI Agent' } = defineProps<{ title?: string }>();
const state = useStore(agentStore);
const elementId = useId();
</script>

<template>
  <section :id="elementId" class="p-4 border rounded-xl shadow-sm bg-white">
    <h2 class="text-lg font-bold text-gray-900">{{ title }}</h2>
    <p class="text-gray-700 mt-2 whitespace-pre-wrap">{{ state.output }}</p>
    <div v-if="state.isThinking" class="mt-2 text-blue-600 animate-pulse">Thinking...</div>
  </section>
</template>
```
### Pattern C: Astro Assembly (The Skeleton)
```astro
---
// src/pages/index.astro
import Layout from '../layouts/Layout.astro';
import AgentDisplay from '../components/AgentDisplay.vapor.vue';
---
<Layout title="AI Workspace">
  <main class="max-w-4xl mx-auto p-8">
    <AgentDisplay title="Code Assistant" client:load />
  </main>
</Layout>
```      
## 7. Reference Material
- When building stores, refer to `./examples/agentStore.ts`.
- When building Vapor components, refer to `./examples/AgentCard.vapor.vue`.
- For Astro directives, search web for "Astro client directives".