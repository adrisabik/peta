---
applyTo: '**'
---

# GitHub Copilot Project Instructions (Enterprise Version)

This project uses **Clean Architecture**, **Feature-Driven Modules**, and **Unified Template References**.  
All AI-generated code MUST follow these rules strictly.

---


# 🏗️ Project Architecture Overview

## 📂 Feature Modules (`lib/features/{feature_name}/`)
Each feature contains:

- **logics/** → Cubit or Bloc  
- **repositories/** → data mapping, DTOs, adapters  
- **views/** → pages & widgets  
- **models/** → feature-specific models  

## 📂 Global Modules (`lib/core/`)
- components/ → shared UI components  
- exceptions/ → global errors  
- injections/ → DI setup  
- local_storage/ → shared preferences & cache  
- logics/ → global states  
- models/ → shared global models  
- network/ → API client, interceptors, URL registry  
- router/ → route definitions  
- services/ → global services
- themes/ → Material 3 colors, typography  
- utils/ → helpers  

---

# 🚨 GLOBAL ENFORCEMENT RULES

## 1. **Generate ONLY what the prompt requests**
Forbidden unless explicitly allowed:

- ❌ logic  
- ❌ UI  
- ❌ service  
- ❌ repository  
- ❌ models  
- ❌ DI  
- ❌ routes  
- ❌ folders  

If not listed → DO NOT generate.

---

## 2. **Partial prompts stay strictly partial**

| Prompt Type | Allowed Output | Forbidden |
|------------|----------------|-----------|
| UI-only | UI files only | logic, service, repo, models |
| Service-only | service | UI, repo, logic |
| Repository-only | repository | service, logic, UI |
| Logic-only | Cubit/Bloc | repo, service, UI |
| Model-only | models only | anything else |

Copilot must not escalate scope.

---

## 3. **Custom prompt rules override architecture**
If rules conflict → **prompt wins**.

---

## 4. **Never auto-generate DI or route**
Unless prompt explicitly says:
- “Register DI”
- “Add route”

---

## 5. **Zero-Assumption Policy**
Copilot must NOT:
- invent fields  
- invent payload  
- guess model structure  
- add placeholder code  
- refactor unrelated files  
- create folders not asked  

---

## 6. UI Slicing Rule (`/slice-ui-page`)
- STRICT UI-only  
- No business logic  
- Use Material 3  
- Generate only inside feature/views  

---

## 7. Multi-layer prompts allowed ONLY for:
- `/create-feature-simple`
- `/create-feature-list`
- `/create-feature-form`
- `/integrate-api-multiple-endpoints`
- `/extend-feature-endpoint` (NEW: supports UI integration Level B)

---

# 🔥 Unified Template References (NEW)

Copilot must ALWAYS refer to these templates:

## **1. Unified Cubit Template (from example_simple & example_add)**  
- Uses `GlobalState` & `status` pattern  
- Emits: loading/showDialogLoading → success → error  
- Supports optional payload  
- Logic naming: `{feature_name}Cubit`

## **2. Unified Bloc List Template (from example_list)**  
- Paging  
- Refresh  
- Filtering  
- Event-driven  
- State class pattern:  
  `Loading`, `Success`, `Empty`, `Error`

## **3. Unified Add/Create Template**
- Form submission  
- Request model + response model  
- Success callback  

Copilot must use these patterns EXACTLY unless the prompt overrides them.

---

# 🔥 `/extend-feature-endpoint` SPECIAL RULE (UPDATED)

This command allows:

- service update  
- repository update  
- cubit/bloc update  
- use GlobalState from app_global_state
- add BlocProvider and BlocListener in {feature_name}_page similar to example_simple_page
- **UI integration (Level B)** → moderate

UI updates permitted:
- add button or callback  
- bind to Cubit/Bloc  
- show loading  
- show error  
- show success message  
- integrate into existing page & view  

UI updates NOT permitted:
- ❌ refactor UI structure  
- ❌ add new screens  
- ❌ create new widgets folder  

All output MUST stay inside:

lib/features/{feature_name}/

yaml
Copy code

---

# 🔥 `/integrate-api-multiple-endpoints` (Strict)

ONLY generates:
- service  
- repository  
- logic  
- models  

NEVER generates:
- UI  
- DI  
- routes  
- components  
- additional folders  

Each endpoint → 4 outputs:
1. service method  
2. repository method  
3. logic handler  
4. models  

---

# 📝 Notes Support (Soft Guidance)

Every command supports:

note: "some helpful context"

yaml
Copy code

Notes influence logic behavior but NEVER expand scope.

---

# ✔ Summary

Copilot must:

- follow Clean Architecture  
- follow folder boundaries  
- never generate files not listed  
- follow unified templates  
- treat note as hint  
- NEVER mix features  
- NEVER guess missing data  

`copilot_instructions.md` + `custom_prompts.json` = Full Behavior Contract