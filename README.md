# Simulador de Status Online

Um aplicativo Flutter que demonstra diferentes abordagens de gerenciamento de estado, implementando um simulador de status online de usuários com funcionalidade de busca.

## 🚀 Funcionalidades

- **Lista de Usuários**: Exibe uma lista de usuários com seus status online/offline
- **Busca em Tempo Real**: Campo de busca que filtra usuários por nome em tempo real
- **Toggle de Status**: Toque em um usuário para alternar seu status online/offline
- **Debounce**: Implementa debounce na busca para otimizar performance
- **Arquitetura MVVM**: Segue o padrão Model-View-ViewModel com separação clara de responsabilidades

## 🏗️ Arquitetura

O projeto implementa o padrão **MVVM** com as seguintes camadas:

### 📁 Estrutura de Pastas

```
lib/
├── models/           # Modelos de dados
│   └── user.dart
├── viewmodels/       # Lógica de negócio e gerenciamento de estado
│   └── online_users_state.dart
├── views/            # Interface do usuário (Widgets)
│   ├── home_screen.dart
│   ├── search_field.dart
│   ├── user_tile.dart
│   └── users_list.dart
├── repositories/     # Camada de dados
│   └── user_repository.dart
└── main.dart         # Ponto de entrada da aplicação
```

### 🔧 Tecnologias Utilizadas

- **Flutter**: Framework de desenvolvimento
- **Riverpod**: Gerenciamento de estado reativo
- **Provider**: Gerenciamento de estado (para comparação)
- **Dart**: Linguagem de programação

## 🧪 Testes

O projeto inclui testes unitários abrangentes:

```bash
flutter test
```

Os testes cobrem:
- ✅ StateNotifier (lógica de negócio)
- ✅ Repository (camada de dados)
- ✅ Filtros e busca
- ✅ Toggle de status
- ✅ Comparação de estados

## 🚀 Como Executar

1. **Instalar dependências**:
   ```bash
   flutter pub get
   ```

2. **Executar testes**:
   ```bash
   flutter test
   ```

3. **Executar aplicativo**:
   ```bash
   flutter run
   ```

## 📱 Funcionalidades Implementadas

### 1. **Busca de Usuários**
- Campo de texto com debounce (500ms)
- Busca case-insensitive
- Filtro em tempo real
- Indicador de carregamento

### 2. **Gerenciamento de Estado**
- **Riverpod**: StateNotifier para gerenciamento reativo
- **Providers**: Para injeção de dependências
- **Estado Imutável**: Garantia de consistência

### 3. **Interface do Usuário**
- Design Material Design 3
- Cards responsivos para cada usuário
- Indicadores visuais de status (cores e ícones)
- Feedback visual para interações

## 🔍 Análise da Implementação

### **Onde a lógica de busca foi implementada?**

A lógica de busca foi implementada em **duas camadas**:

1. **Repository** (`UserRepository`): 
   - Método `searchUsers()` para filtrar dados
   - Lógica de busca case-insensitive
   - Abstração da fonte de dados

2. **StateNotifier** (`OnlineUsersNotifier`):
   - Método `searchUsers()` para gerenciar estado
   - Debounce para otimizar performance
   - Atualização reativa da UI

### **Por que essa abordagem?**

- **Separação de Responsabilidades**: Repository cuida dos dados, StateNotifier cuida do estado
- **Testabilidade**: Cada camada pode ser testada independentemente
- **Reutilização**: A lógica de busca pode ser reutilizada em outros contextos
- **Performance**: Debounce evita chamadas excessivas durante a digitação

## 🎯 Padrões de Design Aplicados

- **MVVM**: Separação clara entre View, ViewModel e Model
- **Repository Pattern**: Abstração da camada de dados
- **State Management**: Gerenciamento reativo com Riverpod
- **Dependency Injection**: Providers para injeção de dependências

## 📊 Métricas de Qualidade

- ✅ **100% dos testes passando**
- ✅ **Cobertura de testes abrangente**
- ✅ **Código limpo e bem documentado**
- ✅ **Arquitetura escalável**
- ✅ **Performance otimizada com debounce**

## 🔮 Próximos Passos

- [ ] Implementar persistência local (SQLite/Hive)
- [ ] Adicionar animações de transição
- [ ] Implementar paginação para listas grandes
- [ ] Adicionar filtros avançados (status, data, etc.)
- [ ] Implementar notificações push
