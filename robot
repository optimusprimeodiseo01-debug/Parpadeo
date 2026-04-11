┌─────────────────────────┐
│ FASE 1: INPUT LAYER     │
└────────────┬────────────┘
             │
             ▼
   web/API/stream data
             │
             ▼
┌─────────────────────────┐
│ noise_filter.py         │
│ (clean signals)         │
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│ trend_filter.py         │
│ (stochastic smoothing)  │
└────────────┬────────────┘
             │
             ▼
        clean signals
             │
             ▼
┌─────────────────────────┐
│ FASE 2: TAPIZ ENGINE    │
└────────────┬────────────┘
             │
             ▼
   ψ matrix builder
             │
             ▼
┌─────────────────────────┐
│ L operator              │
│ L = i(H - H^T)          │
└────────────┬────────────┘
             │
             ▼
        eigenvalues
             │
             ▼
┌─────────────────────────┐
│ score engine            │
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│ FASE 3: VALIDATION      │
└────────────┬────────────┘
             │
             ▼
 entropy + stability test
             │
             ▼
┌─────────────────────────┐
│ decision gate           │
└────────────┬────────────┘
             │
             ▼
┌─────────────────────────┐
│ FASE 4: EXECUTION       │
└────────────┬────────────┘
             │
     BUY / SELL / HOLD
             │
             ▼
 blockchain tx (MetaMask)
             │
             ▼
┌─────────────────────────┐
│ FASE 5: SECURITY        │
└─────────────────────────┘
 private_key vault
 chmod 600
 isolated runner