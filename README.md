# Top-Down Shooter - Godot

Um jogo de tiro top-down simples criado em Godot 4.3.

## Como Jogar

### Controles
- **WASD** ou **Setas**: Mover o personagem
- **Mouse**: Apontar a direção do tiro
- **Espaço** ou **Botão Esquerdo do Mouse**: Atirar

### Objetivo
- Sobreviva o máximo de tempo possível
- Elimine inimigos para ganhar pontos
- Evite ser atacado pelos inimigos vermelhos

### Características do Jogo
- **Player (Azul)**: Triângulo azul que se move e atira
- **Inimigos (Vermelhos)**: Quadrados vermelhos que perseguem o player
- **Projéteis (Amarelos)**: Círculos amarelos que causam dano
- **Sistema de Pontuação**: +10 pontos por inimigo eliminado
- **Sistema de Vida**: Barra de vida que diminui ao ser atacado
- **Spawn de Inimigos**: Novos inimigos aparecem a cada 2 segundos

## Como Executar

1. Abra o projeto no Godot 4.3 ou superior
2. Execute a cena principal `scenes/Main.tscn`
3. Divirta-se!

## Estrutura do Projeto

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
│   └── SpriteGenerator.gd # Gerador de sprites
└── README.md             # Este arquivo
```

## Funcionalidades Implementadas

- ✅ Movimento do jogador com WASD/setas
- ✅ Rotação do jogador baseada na posição do mouse
- ✅ Sistema de tiro com cooldown
- ✅ Inimigos com IA básica de perseguição
- ✅ Sistema de colisão entre projéteis e inimigos
- ✅ Sistema de pontuação
- ✅ Barra de vida do jogador
- ✅ Tela de game over com opção de reiniciar
- ✅ Spawn automático de inimigos
- ✅ Sprites gerados programaticamente
- ✅ Efeitos visuais de dano

## Próximas Melhorias Possíveis

- Adicionar efeitos sonoros
- Implementar power-ups
- Criar diferentes tipos de inimigos
- Adicionar sistema de ondas
- Implementar armas diferentes
- Adicionar partículas de explosão
- Criar sistema de save/load
