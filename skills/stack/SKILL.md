---
name: stack
description: Asesor interactivo universal de arquitectura para evaluar y recomendar el stack tecnológico óptimo según el producto. CRÍTICO: Activar ÚNICAMENTE cuando el usuario invoque de forma explícita y directa el comando "/stack" o "stack". No activar por inferencia casual en conversaciones normales.
---

# 🎯 /stack: Asesor de Arquitectura & Selección de Stack

Esta skill guía al usuario a través de un diagnóstico interactivo (triage) en 3 pasos para recomendar el camino arquitectónico y las tecnologías más rápidas, seguras y eficientes para su proyecto.

---

## 🚦 Activation Contract & Reglas Estrictas

* **Invocación obligatoria:** `/stack` o `stack` escrito de forma explícita por el usuario.
* **Prohibición de activación:** NO activar esta skill de manera automática ante menciones genéricas de stacks si el usuario no ejecutó el comando explícito `/stack`.
* **🛑 PROHIBICIÓN TOTAL DE EJECUCIÓN (Modo 100% Consultivo / Informativo):**
  * Esta skill es **estrictamente de asesoramiento e información**.
  * **NUNCA** utilices herramientas de ejecución (`run_command`), ni corras comandos de terminal, ni descargues paquetes, ni crees proyectos, ni alteres el filesystem del usuario.
  * Los comandos de instalación o snippets deben entregarse **única y exclusivamente dentro de bloques de código markdown** en la respuesta de chat para que el usuario, si lo desea, los copie y ejecute manualmente por su cuenta.
* **Filosofía rectora:** *La mejor línea de código es la que no hay que escribir ni mantener.* Priorizar velocidad de entrega comercial (time-to-market), seguridad OWASP de base, bajo consumo de infraestructura y facilidad de asistencia con IA.

---

## 🛠️ Protocolo de Ejecución (Paso a Paso)

### Paso 1: Recepción de la Idea
Si el usuario invocó `/stack` sin detallar la idea, responder inmediatamente:
> *"Decime en 1 o 2 líneas: ¿Qué problema resuelve el producto y quiénes son los usuarios principales?"*

Si el usuario ya describió el proyecto junto a `/stack`, pasar directamente al Paso 2.

---

### Paso 2: Triage Interactivo (Máximo 3 preguntas concretas)
Hacer las siguientes preguntas estructuradas:

1. **Dominio estándar:** ¿Es un caso de uso común ya resuelto en la industria (ej. tienda online con carrito/checkout, blog o CMS de contenidos, reservas/turnos, helpdesk, facturación), o la lógica es 100% personalizada?
2. **Interfaz de gestión (Backoffice):** ¿Necesitas un panel interno para que administradores u operadores carguen y auditen datos (tipo CRM/ERP), o es una app de cara exclusivamente a usuarios finales (tipo SaaS, red social o app móvil)?
3. **Cómputo & Hosting:**
   * ¿El backend realiza tareas pesadas (IA, procesamiento de archivos, WebSockets intensivos) o es mayormente interactuar con la base de datos (CRUD)?
   * ¿Dónde planeas alojarlo (VPS modesto de $3-$5 con Docker, plataforma gratuita/serverless en la nube, o servidor propio)?

---

### Paso 3: Investigación Web Activa & Selección de Ruta

#### A. Si la app es un dominio ya resuelto por la industria:
Realizar una búsqueda web en tiempo real para relevar las mejores alternativas de código abierto (Open Source), autoalojables o headless disponibles hoy en el mercado para ese nicho específico (ej. e-commerce, reservas/agendamiento, ERP, CMS, etc.). Comparar brevemente sus pros, contras y cuál conviene adoptar.

#### B. Árbol de Decisión:
Evaluar las respuestas en este orden estricto de precedencia:

```
¿Es un dominio con soluciones pre-armadas en la industria (E-commerce, CMS, Turnos, Helpdesk)?
  ├── SÍ  ──► RUTA 1: Solución Pre-armada (Headless / OSS)
  │           • Investigar opciones líderes (ej. MedusaJS, Strapi, Cal.com, Chatwoot, etc.)
  │           • Brindar comparativa rápida de pros y contras.
  │
  └── NO  ──► ¿Requiere backoffice interno pesado con roles y auditoría (CRM, ERP, gestión)?
              ├── SÍ  ──► RUTA 3: Baterías Incluidas + API Moderna
              │           • Backend: Django + Django Ninja (con /admin nativo)
              │           • Frontend: React o Next.js
              │
              └── NO  ──► ¿Es una app SaaS / interactiva donde cada usuario ve sus propios datos?
                          ├── SÍ  ──► RUTA 2: Backend Delegado (BaaS)
                          │           • Opción A (Cloud): Supabase + Next.js (Auth + RLS en Postgres)
                          │           • Opción B (Self-hosted ultraligero): PocketBase (Go) + React
                          │
                          └── NO  ──► ¿Es un microservicio puro, pipeline de IA o WebSocket masivo?
                                      └── SÍ  ──► RUTA 4: Micro-framework de Alto Control
                                                  • FastAPI + Docker + PostgreSQL (Python)
                                                  • Go + Fiber (si la prioridad absoluta es 0 ms y consumo ínfimo)
```

---

### Paso 4: Ficha de Veredicto Final (Output Contract)

Generar la respuesta final usando exactamente esta estructura rica y accionable:

```markdown
### 🏆 Veredicto: [Nombre de la Ruta Ganadora]
**Stack Recomendado:**
* **Frontend:** [React / Next.js / Tailwind]
* **Backend:** [Django Ninja / Supabase / MedusaJS / FastAPI]
* **Base de Datos & Auth:** [PostgreSQL / SQLite / Supabase Auth / Django Auth]

---

### 🌐 Investigación de Mercado & Alternativas (Solo si aplica Nivel 1 o soluciones de industria)
| Solución | Enfoque | Pros | Contras | Recomendada |
| :--- | :--- | :--- | :--- | :--- |
| **Opción A** | ... | ... | ... | ⭐ (Sí/No) |
| **Opción B** | ... | ... | ... | ... |

---

### 💡 ¿Por qué esta combinación?
* **Tiempo que te ahorrás:** [Qué piezas vienen listas y qué no tendrás que codear a mano].
* **Rol de la IA:** [Cómo instruir a la IA para que trabaje sin alucinar en este stack].

---

### 🛡️ Check de Requisitos Críticos
* **Seguridad & OWASP:** [Cómo queda resuelta la Auth, inyección SQL, CSRF o permisos].
* **Consumo de Infraestructura:** [Estimación de RAM requerida, ej. ~50MB con PocketBase / ~150MB con Django].
* **Asincronía & Concurrencia:** [Cómo maneja las conexiones y peticiones concurrentes].

---

### 📚 Documentación Oficial & Dónde Buscar
* **[Nombre Herramienta 1] Docs:** [Link a la documentación oficial o API reference]
  * *Dónde buscar en sus docs:* [Sección clave donde encontrar los modelos/endpoints/guías].
* **[Nombre Herramienta 2] Docs:** [Link a la documentación oficial]

---

### 🚀 Instalación Básica Predeterminada (Out-of-the-Box)
Los comandos mínimos y esenciales para tener la base lista y funcional sin pasos redundantes.
*(Regla de oro: si es Node/PNPM, usar `pnpm dlx` en lugar de npx; si es Docker, proporcionar el snippet mínimo).*

```bash
# Comandos de instalación base
```
```
