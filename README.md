# Documentação de Requisitos  
## Sistema: EcoTrack – Versão MVP  

---

## 1. Objetivo  
Desenvolver um aplicativo Flutter simples para controle de hábitos sustentáveis, utilizando **Provider** para gerenciamento de estado.  

---

## 2. Escopo  
O aplicativo permitirá:  
- visualizar hábitos sustentáveis;  
- marcar hábitos como concluídos;  
- acompanhar um resumo no dashboard;  
- alterar configurações básicas do usuário.  

---

## 3. Requisitos Funcionais (Essenciais)  

### RF01 – Navegação  
O sistema deve possuir navegação com:  
- **BottomNavigationBar** contendo:  
  - Dashboard  
  - Hábitos  
  - Configurações  

- **Drawer (menu lateral)** com acesso às telas do sistema  

---

### RF02 – Listagem de Hábitos  
O sistema deve exibir hábitos utilizando **ListView**, organizados em abas:  
- Pendentes  
- Concluídos  

Exemplos:  
- Economizar água  
- Separar lixo  
- Desligar luz  

---

### RF03 – Concluir Hábito  
O usuário deve poder marcar um hábito como concluído por meio de um **Checkbox**.  

---

### RF04 – Atualização com Provider  
Ao concluir um hábito:  
- ele deve mudar de pendente para concluído;  
- a interface deve ser atualizada automaticamente com **Provider**.  

---

### RF05 – Dashboard  
O sistema deve exibir:  
- quantidade de hábitos concluídos;  
- quantidade de hábitos pendentes.  

---

### RF06 – Configurações  
O sistema deve permitir:  
- alterar o nome do usuário;  
- ativar/desativar modo escuro;  
- redefinir os hábitos.  

---

## 4. Requisitos Não Funcionais (Essenciais)  

### RNF01 – Interface  
Interface simples e organizada.  

### RNF02 – Responsividade  
O app deve funcionar em diferentes tamanhos de tela.  

### RNF03 – Código Organizado  
Separação básica em:  
- telas (view)  
- controller (provider)  
- model  

---

## 5. Regras de Negócio  

- Um hábito só pode estar como pendente ou concluído.  
- Ao ser concluído, o hábito deve mudar de lista automaticamente.  
- O dashboard deve atualizar automaticamente.  

---

## 6. Tecnologias  

- Flutter  
- Provider  