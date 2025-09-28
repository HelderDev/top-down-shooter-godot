# Configuração para Godot 4.5

## Problemas Conhecidos e Soluções

### 1. Erro "Missing UI"
Este erro pode ocorrer devido a diferenças na forma como o Godot 4.5 carrega as cenas. As correções aplicadas incluem:

- ✅ Verificações de segurança em todos os scripts
- ✅ Aguardar um frame antes de conectar sinais
- ✅ Debug messages para identificar problemas
- ✅ Correção da ordem dos recursos na cena UI

### 2. Como Testar o Projeto

1. **Abra o Godot 4.5**
2. **Importe o projeto** (selecione a pasta TopDownShooter)
3. **Execute a cena principal** `scenes/Main.tscn`
4. **Verifique o Output** para mensagens de debug

### 3. Mensagens de Debug Esperadas

Quando o jogo iniciar corretamente, você deve ver no Output:

```
GameManager: Iniciando...
UI: Iniciando...
UI: ScoreLabel encontrado: true
UI: HealthBar encontrado: true
UI: GameOverPanel encontrado: true
UI: RestartButton encontrado: true
UI: GameOverPanel ocultado
UI: RestartButton conectado
UI: Player encontrado: true
UI: Sinais do player conectados
GameManager: Player encontrado: true
GameManager: UI encontrada: true
GameManager: SpawnPoints encontrados: true
GameManager: Sinais do player conectados
GameManager: Timer de spawn iniciado
```

### 4. Se Ainda Houver Problemas

Se você ainda receber erros:

1. **Verifique se todas as cenas estão carregando**:
   - Player.tscn
   - UI.tscn
   - Enemy.tscn
   - Bullet.tscn
   - Main.tscn

2. **Verifique se todos os scripts estão corretos**:
   - Player.gd
   - UI.gd
   - GameManager.gd
   - Enemy.gd
   - Bullet.gd
   - SpriteGenerator.gd

3. **Tente executar uma cena individual** primeiro:
   - Execute Player.tscn para testar o player
   - Execute UI.tscn para testar a interface

### 5. Controles do Jogo

- **WASD** ou **Setas**: Mover
- **Mouse**: Apontar direção do tiro
- **Espaço** ou **Botão Esquerdo**: Atirar

### 6. Estrutura do Projeto

```
TopDownShooter/
├── project.godot          # Configuração do projeto
├── scenes/                # Cenas do jogo
│   ├── Main.tscn         # Cena principal
│   ├── Player.tscn       # Cena do jogador
│   ├── Enemy.tscn        # Cena do inimigo
│   ├── Bullet.tscn       # Cena do projétil
│   └── UI.tscn           # Interface do usuário
├── scripts/              # Scripts GDScript
│   ├── Player.gd         # Lógica do jogador
│   ├── Enemy.gd          # Lógica do inimigo
│   ├── Bullet.gd         # Lógica do projétil
│   ├── GameManager.gd    # Gerenciador do jogo
│   ├── UI.gd             # Interface do usuário
│   ├── SpriteGenerator.gd # Gerador de sprites
│   └── DebugHelper.gd    # Utilitário de debug
└── README.md             # Documentação principal
```

### 7. Recursos Gerados Programaticamente

O jogo usa sprites gerados por código, então não precisa de arquivos de imagem externos:
- **Player**: Triângulo azul
- **Inimigos**: Quadrados vermelhos
- **Projéteis**: Círculos amarelos
