# 📌 Sistema de Stamina - MTA:SA

Sistema de stamina (energia) para corrida, com consumo, regeneração e estado de exaustão.

---

## 🚀 Funcionalidades

- Sistema de stamina em tempo real
- Consumo ao correr
- Regeneração automática
- Estado de exaustão (player fica incapaz de correr)
- Recuperação automática após descanso
- Controle de velocidade baseado no movimento do player
- Interface simples na tela (texto de stamina)

---

## 📂 Arquivos

- client.lua → Sistema completo de stamina

---

## ⚙️ Configuração

Dentro do código:

self.maxStamina = 100   -- stamina máxima
self.regenRate = 10     -- velocidade de regeneração
self.decreaseRate = 20  -- velocidade de consumo

---

## 🧠 Funcionamento

### Sistema de Stamina

- A stamina varia de 0 a 100
- Diminui quando o player está correndo
- Regenera automaticamente quando parado

---

### Detecção de corrida

O player só consome stamina quando:

- Está em movimento (velocidade > 5)
- Está no chão
- Está pressionando a tecla de correr (space)

---

### Exaustão

Quando a stamina chega a 0:

- O player entra em estado de exaustão
- Controles são bloqueados parcialmente
- Animação é aplicada

setPedAnimation(player, 'FOOD', 'EAT_Vomit_P')

---

### Recuperação

Quando a stamina atinge 50%:

- O player sai do estado de exaustão
- Controles são restaurados
- Animação removida

---

## 🎮 Interface

Exibe na tela:
Stamina: 75%

---

## 🎯 Teclas

- SPACE -> Controla corrida (consome stamina)

---

## 🔄 Atualização

O sistema roda em tempo real usando: "onClientRender"

---

## ⚠️ Observações

- Funciona apenas no client-side
- Não depende de banco de dados
- Sistema simples e leve

---

## 💡 Melhorias futuras (ideias)

- Barra visual (HUD)
- Sons de cansaço
- Integração com sistema de fome/sede
- Buffs (energia extra)
- Sistema de corrida mais realista
