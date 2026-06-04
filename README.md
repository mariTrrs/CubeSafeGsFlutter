# CubeSafe 🛰️

Aplicativo mobile desenvolvido em Flutter para monitoramento e proteção de pequenos satélites (CubeSats) em órbita baixa terrestre (LEO).

---

## 📋 Sobre o projeto

O CubeSafe oferece uma interface simples e funcional para operadores acompanharem a situação orbital de seus satélites, detectarem riscos de colisão com detritos espaciais e planejarem manobras de evasão quando necessário.

---

## 🚀 Funcionalidades

- Monitoramento de satélites com status de risco em tempo real
- Simulador de risco orbital com parâmetros ajustáveis
- Lista de alertas orbitais com filtros por nível de risco
- Planejador de manobra de evasão
- Busca e filtragem de satélites por nome e status

---

## 🗂️ Estrutura do projeto

```
lib/
├── main.dart
├── navigation/
│   ├── app_routes.dart          # Nomes das rotas
│   └── app_navigation.dart      # Geração e controle das rotas
├── models/
│   ├── satellite.dart           # Model do satélite + enum RiskStatus
│   ├── orbital_alert.dart       # Model do alerta orbital
│   └── maneuver_plan.dart       # Model do plano de manobra
├── repository/
│   ├── satellite_repository.dart  # Dados mockados de satélites
│   └── alert_repository.dart      # Dados mockados de alertas
├── screens/
│   ├── splash_screen.dart
│   ├── onboarding_screen.dart
│   ├── dashboard_screen.dart
│   ├── satellites_screen.dart
│   ├── satellite_detail_screen.dart
│   ├── risk_simulator_screen.dart
│   ├── alerts_screen.dart
│   └── maneuver_planner_screen.dart
└── widgets/
    ├── app_logo.dart
    ├── cubesafe_app_bar.dart
    ├── risk_status_chip.dart
    ├── info_card.dart
    ├── satellite_card.dart
    └── alert_card.dart
```

---

## 🗺️ Fluxo de navegação

```
SplashScreen
     │
     ▼ (automático após 3s)
OnboardingScreen
     │
     ▼ (botão Começar)
DashboardScreen
     │
     ├──► SatellitesScreen
     │         │
     │         ▼ (toque no card)
     │    SatelliteDetailScreen
     │         │
     │         ├──► RiskSimulatorScreen
     │         │
     │         └──► ManeuverPlannerScreen
     │
     ├──► RiskSimulatorScreen
     │
     └──► AlertsScreen
               │
               └──► ManeuverPlannerScreen
```

---

## 📱 Telas

### 1. Splash Screen
![Splash Screen](\assets\images\README\SplashScreen.png)

---

### 2. Onboarding
![Onboarding 1](.\assets\images\README\Onboarding1.png)
![Onboarding 2](.\assets\images\README\Onboarding2.png)
![Onboarding 3](.\assets\images\README\Onboarding3.png)

---

### 3. Dashboard
![Dashboard](.\assets\images\README\Dashboard.png)

---

### 4. Satélites
![Satélites](.\assets\images\README\Satelites.png)

---

### 5. Detalhe do Satélite
![Detalhes do Satélite](.\assets\images\README\DetalhesSatelite.png)

---

### 6. Simulador de Risco
![Simulador de Risco](.\assets\images\README\SimuladorRisco.png)

---

### 7. Alertas Orbitais
![Alertas Orbitais](.\assets\images\README\Alertas.png)

---

### 8. Planejador de Manobra
![Planejador de Manobra](.\assets\images\README\PlanejadorManobra.png)

---

## 👩‍💻 Grupo

Desenvolvido como projeto avaliativo da disciplina de Desenvolvimento Mobile Cross-Platform com Flutter por:
 - Graziely Tavares - RM 559111
 - Mariana Pacheco - RM 558956
 - Mayara Tavares - RM 559031 
