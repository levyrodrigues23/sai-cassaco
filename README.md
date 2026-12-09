# Sai, Cassaco!

Madrugada num sítio do interior do Ceará. A Vó, de vassoura e lamparina na mão, protege as seis galinhas do quintal dos cassacos que entram pela cerca e descem dos coqueiros. Se aguentar até o galo cantar às 5h, ela ganha. Se o cassaco levar três galinhas (no Normal), ela perde.

Feito em Godot 4.7.1 por José Levy, Pablo Barbosa e Jhefferson Souza.

Jogue no navegador: https://joselevy.itch.io/sai-cassaco

## Como jogar

| Ação | Teclas |
|---|---|
| Andar | W A S D ou setas |
| Vassourada | Espaço |
| Pausar (e voltar ao início) | Esc |

- Olhos brilhando num buraco da cerca ou palhas balançando no coqueiro: tem cassaco chegando.
- Esc pausa o jogo e pergunta se você quer voltar ao menu inicial. O jogo também pausa sozinho quando a janela perde o foco.
- Uma vassourada faz o cassaco largar a galinha, mas ele solta o fedor. Dentro da nuvem a Vó fica lenta.

## Telas e menus

- **Tela inicial:** Jogar, Comandos, Configurações, Créditos e Sair. No navegador o botão Sair não aparece.
- **Dificuldade:** ao clicar em Jogar, escolha Fácil, Normal (padrão), Difícil ou Hardcore. A escolha fica salva em `Jogo.dificuldade` (0 a 3).

| Dificuldade | Perde com | Ataques a cada | Cassacos juntos | Velocidade do cassaco |
|---|---|---|---|---|
| Fácil | 4 galinhas | 7 a 3 s | até 2 | 20% menor |
| Normal | 3 galinhas | 6 a 2 s | até 3 | normal |
| Difícil | 2 galinhas | 5 a 1,5 s | até 4 | 20% maior |
| Hardcore | 1 galinha | 4 a 1 s | até 5 | 40% maior, e a lamparina ilumina menos |

- **Configurações:** três controles de volume (Geral, Música, Efeitos e ambiente), ligados aos canais de áudio `Master`, `Musica` e `SFX` do `default_bus_layout.tres`.
- **Comandos:** tabela de teclas e uma explicação curta de como jogar.
- **Créditos:** equipe e autores dos sons.
- **Pausa:** aparece durante a partida com Esc ou ao perder o foco da janela. Sim volta ao menu inicial, Não continua a partida.
- **Vitória e derrota:** mostram o resultado (na vitória, quantas galinhas sobraram) e têm os botões Jogar de novo e Início.
- Esc também volta ao menu nas telas de Configurações, Comandos e Créditos.

## Estrutura

```
cenas/jogo/   cena do quintal (Vó, galinhas, cassacos, fedor)   José Levy
cenas/telas/  início, dificuldade, créditos, comandos, configurações,
              pausa, vitória e derrota                          Pablo Barbosa
default_bus_layout.tres  canais de áudio Master, Musica e SFX   Pablo Barbosa
assets/       sprites, música, efeitos e fonte                  Jhefferson Souza
shaders/      escuridão com a luz da lamparina                  Jhefferson Souza
scripts/      scripts de todas as cenas
```

## Como abrir

1. Instale o Godot 4.7.1.
2. No Godot, clique em **Importar** e escolha o `project.godot` desta pasta.
3. Rode com **F5**.

## Créditos

Veja a tela de créditos do jogo.
