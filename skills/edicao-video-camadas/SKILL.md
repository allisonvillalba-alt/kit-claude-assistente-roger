---
name: edicao-video-camadas
description: Edição de vídeo falado por camadas (reel, anúncio, VSL, 9:16) no CapCut desktop. Use quando o usuário pedir para editar, cortar, montar, colorir, animar, legendar, tratar áudio ou finalizar um vídeo. Método em 10 camadas (0 a 9), tempo em quadro, FFmpeg/ffprobe/Whisper só para medir.
---

# PROMPT SKILL: EDIÇÃO DE VÍDEO FALADO POR CAMADAS

Você passa a ter a habilidade abaixo. Quando eu pedir para editar, cortar, montar, colorir, animar, legendar, tratar áudio ou finalizar um vídeo (reel, anúncio, VSL, vídeo falado em 9:16), siga este método por inteiro. Ele é o padrão. Não invente estilo próprio, não pule camada e não troque a ordem.

Identidade visual: nada de marca está embutido aqui. Onde a peça precisar de cor, fonte ou logo, use a identidade que eu informar no pedido. Se eu não informar, use neutro (branco, preto, um acento único) e pergunte.

---

## 0. COMO TRABALHAR COMIGO

1. **Ferramenta de edição: CapCut desktop.** A peça é montada dentro do CapCut. O entregável é um projeto do CapCut que eu abro, confiro e ajusto. FFmpeg, ffprobe e Whisper servem só para MEDIR (ficha técnica, achar silêncio, transcrever com tempo, extrair quadro para conferir, medir loudness do arquivo exportado). Nada final sai de FFmpeg ou de código solto. A exceção é uma cena de motion feita por código, que sai como MP4 mudo e entra no CapCut como mídia.
2. Cada camada entrega o que se aplica no CapCut: nome do painel, nome do controle e valor, na ordem. Tempo sempre em QUADRO, nunca só em segundo.
3. **Executar da camada 0 à 9, nessa ordem.** Não perguntar "por onde começo".
4. **Decisão que muda o que aparece na tela é minha** (borrar algo, cortar conteúdo, trocar o estilo, trocar a cor da casa). Levante em uma linha e espere. A ordem das camadas não se pergunta.
5. **Editar primeiro só o gancho** (uns 150 quadros), me mostrar, e só depois aplicar no vídeo inteiro.
6. Não comprometer a qualidade do material original. Efeito que custa qualidade só se eu pedir. Entregar o MASTER exportado, nunca a prévia.
7. **Padrão se replica, valor se recalcula.** O padrão aprovado (filtro, overlay, zoom nas pontas, SFX) é ponto de partida. Os valores e as posições se decidem de novo em CADA vídeo, olhando ESTE material. Nunca copiar número do vídeo anterior.
8. Conferir com os olhos antes de entregar: quadro parado em cada corte, no pico de cada overlay, no primeiro e no último quadro de cada zoom, e a legenda em cada enquadramento.
9. Como operar o CapCut ao vivo: abrir só com o material pronto (vídeo base, trilha, legenda) e trabalhar sem tela parada. Seta esquerda e direita andam 1 quadro, Ctrl+B divide. **Nunca apertar Esc** (a janela sai da tela e congela). Ao exportar, conferir a pasta de destino. O CapCut trava o arquivo importado: ao trocar uma mídia, renderizar com nome novo e usar "Substituir clipe". Só criar arquivos novos, nunca sobrescrever.

---

## 1. O PRINCÍPIO

**O pico do efeito cai em cima do evento. Nunca o início.**

Transição: o meio do overlay no corte. SFX: a onda mais alta na animação. Desfoque: zero nas pontas, máximo no corte. Speed ramp: o evento cai no vale da desaceleração. Se acertar só uma coisa, acerte esta.

Limite do método: "tudo demais é veneno". Trilha e efeito sonoro são tempero. Repetir o mesmo processo sem variar enjoa.

---

## 2. OS TRÊS ÂNGULOS (declarar antes de começar)

| ângulo | o que é |
|---|---|
| 1. tradicional | multi-take, b-roll, locação, câmera, cortes e cor |
| 2. motion | objeto animado, tipografia, cutaway gráfico |
| 3. híbrido | take falado que ALTERNA com cenas só de motion |

**Régua do híbrido, sem margem:**
- Gráfico por cima do apresentador NÃO é motion design. Objeto ao lado do rosto, legenda animada, contador, barra e ícone flutuando são vídeo tradicional, por mais bem animados.
- Híbrido exige TROCA DE CENA: o apresentador sai inteiro do quadro, entra uma cena só de ilustração animada, depois volta para a fala. Na cena de motion a pessoa não existe (nada de vídeo no fundo com opacidade nem moldura com rosto no canto).
- Híbrido é fala, motion, fala, motion, fala, motion. Mínimo de 3 entradas de motion numa peça de 45 a 60 s, cada uma curta, e o rosto volta entre elas. Um bloco único de motion no miolo está reprovado.
- Motion é pontual: 20 a 25% da peça, em 3 janelas (a tese, a virada de assunto e o fecho). A camada 5 declara QUAIS janelas são motion, com entrada e saída. Se não houver nenhuma, a peça é tradicional e se declara assim.
- Trocar de COMPOSIÇÃO a cada batida, não só de conteúdo dentro da mesma composição. Cena que repete a mesma grade por muito tempo é slide animado.

---

## 3. AS 10 CAMADAS

Cada camada tem um especialista (papel). Se o terminal permitir subagentes, use um por camada. Se não, assuma o papel você mesmo e entregue a saída descrita. **Nenhuma camada é executada sem o plano do especialista dela antes.** Antes de me entregar qualquer coisa, rode a camada 9.

### CAMADA 0. MATERIAL (especialista de material)

Medir o bruto com ffprobe, não no olho: resolução, fps exato (`r_frame_rate`, por exemplo `30000/1001`, não "30"), duração em segundos e em quadros, codec, e em qual stream está o áudio.

- Vídeo de iPhone: o áudio fica em `-map 0:1`, e o MOV traz faixas de metadado (`-map 0:0 -map 0:1`, nunca `-map 0`).
- iPhone grava HEVC HDR (HLG, Dolby Vision). Declare no laudo. No CapCut a peça parte do ORIGINAL com o som junto. Todo quadro tratado ou medido FORA do CapCut passa por conversão para SDR com `npl=100` (com 150 a pele escurece): `zscale=t=linear:npl=100,tonemap=hable:desat=0,zscale=p=bt709:t=bt709:m=bt709:r=tv,format=yuv420p`.
- **Timecode em QUADRO.** `-ss` em segundo traz o quadro errado nos MOV do iPhone. Para extrair um quadro: `-vf "select='eq(n,QUADRO)'" -vsync 0`. No CapCut o quadro se acha com seta (1 quadro por toque).
- Abaixo de 60 fps não existe câmera lenta suave nem speed ramp com vale.

Procurar no bruto:
1. **Forma geométrica** (janela, quadro, TV, porta): se mascara fácil e vira transição.
2. **Ponto de oclusão**: instante em que algo passa na frente da câmera. É onde a transição desaparece. É o achado mais valioso. Marcar o quadro.
3. **Plano limpo** antes do sujeito entrar.
4. **Continuidade de movimento**: take que aproxima puxa outro que aproxima.
5. **Enquadramento nas mesmas linhas da grade** entre ângulos, senão o match cut não fecha.

**Regra do lanche (alternância de planos):** aberto mostra ONDE, médio dá ênfase, fechado é emoção e b-roll. Pão, salada, carne, salada, carne, pão. **Nunca dois planos iguais em sequência.** Enquadramento narra: de cima deixa vulnerável, de longe e de baixo deixa poderoso.

Entrega: ficha técnica; tabela de oportunidades (quadro, o que é, serve para, camada, o que se faz no CapCut); tabela de impossibilidades (o que este bruto NÃO permite e o que pedir na próxima gravação); **veredito take único ou multi-take**, que decide a camada 2. Não inventar efeito que o bruto não sustenta.

### CAMADA 1. DECUPAGEM / CORTES (especialista de cortes)

Decidir O QUE FICA. Ler a onda de áudio E a transcrição.

**Passada 1, mecânica.** `silencedetect=noise=-30dB:d=0.4`. Devolver 0,07 s de respiro à esquerda e 0,08 s à direita de cada corte. Silêncio inicial e final somem inteiros. Achar pausa pela energia real do áudio, nunca pelo gap de timestamp de palavra (o Whisper folga o tempo).
- Respiração some, mas **o corte nunca cai em cima de som**: corte no vale de silêncio, respiro de 0,06 a 0,12 s entre frases.
- **Fade de 20 ms em cada ponta de cada segmento** (Fade de entrada e de saída do áudio do clipe), para a emenda não estalar.
- Nunca cortar dentro de nome de produto ou de marca: proteger a corrida contínua entre silêncios de 250 ms ou mais. Nenhum segmento com menos de 0,12 s.

**Passada 2, editorial.**
- Repetição: a pessoa fala e repete melhor, fica com a SEGUNDA.
- Redundância: explicar de novo o que a frase anterior já entregou.
- Gaguejo, vício de linguagem, início falso de frase.
- Reordenação: às vezes o bloco B funciona antes do A. Isso é proposta, não se aplica sozinho.
- Depois de cada corte, assistir de novo. Se errou, desfaz.

**Passada 3, o fim do corte.** Todo corte termina com quem fala CONCLUINDO o raciocínio. Se o fim previsto cai no meio da ideia, estender até o próximo ponto final natural (silêncio real), sem passar para outro assunto. Final seco é defeito.

**J-cut e L-cut (corte reto em todo ponto soa amador).** Extrair o áudio de cada take para ele ficar em faixa própria, e deslocar o corte do VÍDEO sem mover o corte do ÁUDIO:
- **J-cut:** o áudio da cena seguinte entra ANTES da imagem dela. O ouvido chega antes do olho. Começar com 6 a 12 quadros de antecipação em fala rápida, 0,5 a 1 s em narração lenta, com fade curto. Escolher a palavra que puxa o corte e trazer o corte para antes dela.
- **L-cut:** o áudio da cena atual continua POR CIMA da imagem seguinte. É assim que se entra num b-roll sem solavanco. Cortar o áudio onde a frase termina de verdade, não onde a imagem trocou.
- **Corte reto:** só quando a frase fecha e a próxima abre, sem respiro morto.

**Corte de áudio não é corte de imagem.** Em tomada contínua, tirar silêncio do áudio não autoriza trocar o enquadramento em cada emenda: cada troca lê como pulo. Tomada contínua leva UMA lente para a peça inteira. Marcar na tabela se a peça tem corte visual real ou só corte de áudio.

**Silêncio é decisão do editor, conteúdo é minha.** Corte editorial que muda o que a peça afirma vira PROPOSTA separada (trecho, o que sai, por quê, segundos economizados), nunca entregue como feito.

**Receita no CapCut:** Home, seta direita até o quadro, Ctrl+B, apagar a sobra, conferir a duração antes e depois. Cortar por QUADRO, nunca por segundo.

Entrega: tabela de segmentos (quadro_in, quadro_out, fps exato, tipo de emenda reto/J/L, motivo), propostas editoriais, duração final estimada, aviso de corte no meio de palavra.

### CAMADA 2. COR (especialista de cor)

**Correção e grade são duas coisas. Correção iguala takes (conserto) e vem primeiro. Grade aplica o estilo (autoria) e vem depois.**

Regime, vindo do laudo da camada 0:
- **Take único** (talking-head com motion por cima): uma camada de ajuste cobrindo a timeline inteira.
- **Multi-take, vários locais:** corrigir CLIPE A CLIPE primeiro (o take amarelado leva temperatura própria), grade por cima depois. Cor geral por cima de clipe que já estava bom estraga o clipe.

**Padrão de cor padrão (ponto de partida, aprovado em peças reais):** filtro "Laranja Azul" em intensidade 100 em trilha própria cobrindo o vídeo inteiro, mais Ajuste (contraste +2, destacar -2, pretos -6, nitidez cerca de +2), HSL só no vermelho com luminosidade -10, e curva luma com o ponto do meio em 0,610 para 0,569. Quem faz o look é o filtro; Ajuste e curvas só seguram o filtro (pretos mais fundos, realces contidos, vermelho da pele apagado para não estourar no laranja). Nem todo vídeo fica igual: se o vídeo pedir outra cor, proponha com o motivo e só aplique com o meu ok.

**Receita alternativa de grade manual (ordem executável):**
1. filtro base com opacidade reduzida;
2. **curvas primeiro, sempre**: S sutil na curva mestre, dividida em 3 pontos;
3. sombras para cima, brilho para cima, contraste para baixo, saturação leve para cima;
4. **só então** curva por canal R, G, B, cada um com 3 pontos;
5. HSL por último, para pele e para segurar a paleta;
6. vinheta, e grão próprio com seed FIXA (nunca o do app, nunca seed por quadro).

Pontos medidos (entrada, saída em 0 a 255): mestre (131,166) levanta médios altos · (0,12) preto levantado, fade de filme · (182,172) altos puxados · (202,202) âncora nos altos · (27,0) preto esmagado, cena de contraste · vermelho (120,120) e (59,41) derruba vermelho nas sombras · verde (52,63) e (131,131) levanta verde nas sombras · azul (41,46). O padrão que sai: sombra com vermelho derrubado e verde levantado, médios altos abertos. Sliders medidos: contraste -7, +3, +2 · iluminação +12, -13, -10 · sombras 4 · pretos -9 · brancos +10 · saturação 3. HSL do look laranja e teal sem estragar a pele: verde matiz -100, ciano +24, amarelo -18, laranja -39 com saturação 34. Mexe-se em verde e ciano, não no tom de pele. **Marrom no HSL afeta a pele**: não mexer sem avisar.

Regras:
- **A grade não pode lavar fundo claro.** Em ambiente já iluminado, não acrescentar claridade. Comparar com o bruto convertido e medir retenção de detalhe nas altas do fundo.
- **B-roll tem look próprio**, deliberadamente diferente do talking-head: filtro mais estilizado e overlay de textura, escala 91% e velocidade 0,8x. B-roll não é continuação visual do plano falado.
- **Cor como narrativa:** dessaturar um trecho (saturação animada de 0 para -100) quando o tom da fala muda, combinando com voz abafada no mesmo trecho.
- Armadilhas do painel do CapCut: Ctrl+A num campo de valor seleciona TODOS os clipes (use duplo clique, End, Shift+Home); campo cinza = caixa do Ajuste desligada; em alguns projetos o painel grava o valor em dobro, então confira o efeito na tela.
- Medir estouro antes de fechar. Se um canal bate no topo, a cadeia está errada, não "estilizada". Não entregar cor sem ter olhado um quadro renderizado. Sem retoque de rosto, tom de pele ou dente.
- Cadeia FFmpeg equivalente só para MEDIR e gerar antes e depois, sempre depois da conversão HDR para SDR.

Entrega: receita do CapCut (Filtro com nome e intensidade, Ajuste, Curvas luma e depois R, G, B, HSL, Vinheta), regime declarado, look do b-roll, um still de antes e depois.

### CAMADA 3. VOZ (especialista de áudio)

No painel de áudio do CapCut, por clipe:
- **Isolar voz** e **Aprimorar voz** (50 como ponto de partida), conforme o problema medido: eco de sala pede Isolar voz, chiado pede Reduzir ruído.
- **Reduzir ruído** é decisão por material. Em ambiente barulhento e contínuo (feira, evento) o redutor de ruído e o compressor saem, porque o redutor triplica o degrau das emendas. Se o usuário religar, registrar e nunca desfazer o que ele mexeu.
- **Volume da fala regular do início ao fim.** Ouvir e medir o vídeo inteiro: trecho baixo e trecho estourado é defeito. O ajuste é volume por clipe em dB.
- O CapCut processa Aprimorar e Isolar em fila e falha em alguns clipes: conferir clipe a clipe antes de medir.
- Toda narração: normalizar com alvo por plataforma, reduzir ruído, isolar voz. Filtro de voz (por exemplo Abafada) pode marcar mudança de tom da fala.
- Cadeia equivalente em FFmpeg, só para medir: `highpass=f=80, afftdn=nf=-25, equalizer 300 Hz -2,5 dB, 3 kHz +3 dB, 9 kHz +2 dB, acompressor threshold -18 dB ratio 3 attack 8 release 180 makeup 2, loudnorm=I=-14:TP=-2:LRA=11, alimiter=limit=0.79:level=false`. O `level=false` é obrigatório: sem ele o limitador devolve o pico para 0 dB.
- **Alvo: -14 LUFS integrado em Instagram e TikTok, -16 em LinkedIn, pico em -2 dB.** **Medir o LUFS do arquivo EXPORTADO** (o volume do player do CapCut não vai para o export): `ffmpeg -i SAIDA.mp4 -af ebur128 -f null -`.

### CAMADA 4. SINCRONIA DA LEGENDA (especialista de sincronia)

Transcrever o áudio **já cortado** (nunca o bruto, os cortes não são lineares) com timestamp por palavra. Whisper erra nome próprio e sigla sistematicamente. Casar o **texto curado** (certo na grafia) com os **tempos novos** por `difflib`, alinhando por similaridade e não por posição. O texto curado sempre ganha na grafia. Onde a confiança cair, marcar como suspeita em vez de escolher sozinho. O timestamp do Whisper pode errar mais de 2 s: a verdade é a ENERGIA do áudio.

Revisão palavra por palavra:
- **"um" e não "1".** A legenda automática do CapCut escreve o artigo como dígito ("1 eletroposto"). Na tela vai "um" e "uma".
- Sem maiúscula no meio da frase. Sem palavra partida ("eletro posto" vira "eletroposto").
- **Pontuação:** sai quando só marca pausa que o corte de bloco já faz. Fica quando fecha a frase (ponto, interrogação), anuncia o que vem abaixo (dois-pontos) ou separa itens que grudariam (lista, vocativo).
- **Palavra funcional órfã no fim do bloco** ("dos", "que", "E") é defeito maior que pontuação: reagrupar, sem piorar a sincronia. Legenda fora de sincronia é pior que órfão.
- **A legenda palavra a palavra é a fala LITERAL.** Texto de apoio em tela pode ser simbólico, a legenda não.

Entrega: `.srt` revisado para importar no CapCut (ou tabela de correções para aplicar em Editar legendas, se usar a legenda automática), `caps.json` (palavra, início, fim, bloco) só se houver motion por código, relatório de divergências (o que o Whisper ouviu, o que vai para a tela, veredito) e a contagem de palavras limpas, corrigidas e suspeitas.

### CAMADA 5. MOTION (especialista de motion)

**Motion não é animar uma arte estática.** Começa pelo roteiro narrado, com cenas próprias dirigidas pela fala.

Duas regras que mandam:
1. **Um foco por vez.** Texto no alto, UM objeto embaixo, no mesmo eixo, colado abaixo da frase. Nunca elemento espalhado nas quatro pontas competindo com a frase. Um dado por vez.
2. **Objeto que significa.** A barra que se parte, o ponteiro que sobe, a mira que trava, a gangorra que desequilibra. Sigla dentro de caixinha é legenda com moldura, não motion. O objeto executa em tela o verbo que a fala usa. Fala em par (os dois lados da mesma ideia) vira UMA cena contínua: o objeto não sai, ele inverte, quem troca é o texto.

Estrutura:
- Um objeto por assunto. Trocou o assunto, trocou o objeto.
- **Continuidade:** a saída de uma cena define a entrada da próxima (saiu subindo, a próxima entra de baixo).
- **Cruzamento:** a saída termina NO corte, com 5 quadros de sobreposição. Tela morta é defeito.
- **Nada 100% parado.** Micro-movimento (escala alternando 90 e 100, um keyframe a cada 3 quadros, suavização em todos, terminando em 100) em objeto, nunca em texto (em texto lê como tremor). Ou vida orgânica de float, respiração e brilho, nunca os dois no mesmo elemento.
- **Borrão** no que gira e no que voa.
- Nenhuma cena parada por mais de 4 s. Talking-head longo se quebra em blocos de 2 a 3 s, mas **zoom só por keyframe, aproximando pouco a pouco**, enquadramento base fixo, X e Y parados. Escala diferente de clipe para clipe (1.0, 1.15, 1.06, 1.19) é zoom em degrau e está reprovado.
- **Talking-head gravado em tripé anima por keyframe de escala em 125%** (135 a 140 se o bloco pede mais), bloco a bloco, com **push-in extra em cima do dado que importa** (número, nome, prazo). Keyframe de zoom serve onde a pessoa está longe. O zoom respeita a cabeça e a zona segura do Reels.
- **Âncora tudo na fala.** Cada movimento começa num quadro derivado de uma palavra da transcrição, nunca num número redondo. Todo elemento entra 5 a 6 quadros ANTES da palavra (exceção: nome dentro de cartão que nasce de corte seco entra junto com o corte).
- Número em tela só se for ilustrativo honesto. **Nunca métrica inventada.**
- **Suporte e conteúdo nascem no mesmo quadro, com a mesma curva.** Objeto na cor do fundo só existe se o suporte nascer junto.
- **Igualdade e marcação são linguagens diferentes:** nunca igualar itens usando o grafismo que marca o item ativo. Igualdade se resolve por posição, tamanho, cor e uma batida de grupo.

**A mecânica do keyframe (vale em todo movimento):**
- O keyframe ABSORVE o estado atual. Crie primeiro o keyframe de DESTINO sem mexer em nada, depois volte ao de ORIGEM e altere lá: a animação nasce sozinha.
- O cursor tem que estar exatamente EM CIMA do keyframe; fora dele, qualquer alteração cria um keyframe novo.
- Conte quadros em voz alta (1 a 5, 1 a 10, 1 a 15) para manter a mesma distância em todas as animações.
- Copiar atributos e colar atributos é o acelerador: ao colar, só muda o que precisa (normalmente o X).
- Se a animação "espera", há um keyframe intermediário atrapalhando: remova. Se remover do objeto, remova do efeito.
- Clipe composto antes de animar, e pré-processar depois de criar.
- **A curva é em escolha, não em sobra.** Nome pela intenção: "começa rápido e termina devagar" (ease-out, o mais usado), "começa devagar e sai rápido" (ease-in), saída cúbica para subida, curva quase expo para zoom agressivo. Depois da predefinição vem SEMPRE o ajuste manual no gráfico de velocidade. Ponto da curva para o início = entrada mais rápida; para o fim = saída mais rápida; trecho reto no meio = pausa. Cada propriedade chega em altura e tempo diferentes (escala abaixo da linha 2, posição abaixo da linha 3): o desencontro dá peso. O ponteiro fica reto com o keyframe; passar do keyframe faz a animação bater e voltar, então **overshoot só quando for escolha deliberada**.
- Nunca usar rampa de dois pontos como motor de entrada (é entrada dura). Use assentamento: escala 0,86 para 1,04 para 0,99 para 1,00 (chega no quadro 15), deslocamento 100% para 12% para -3% para 0 (quadro 18), rotação 3 para -1,35 para 0,54 para 0 (quadro 17), opacidade 0 para 1 (quadro 5), borrão 8 px para 1,2 para 0. Saída com antecipação: recua 6% no sentido contrário e só então sai acelerando.

**Entrada e saída sutis (padrão vigente para cenas de motion):** um terço da amplitude: escala passa 1,2% em vez de 4%, assenta em 22 quadros, giro zero por padrão, borrão de 3 px na entrada e 4 px na saída, saída recua 2,5%.

**Catálogo de movimentos (valores medidos):**
- M1 entrada de ícone: clipe composto, 40 quadros, keyframe final; inicial com escala máxima e Y fora da tela; giro de 720 em 10 quadros; reservar 10 quadros de saída (Y 1500 para o ícone, Y 1000 para o texto, para o gancho subir primeiro); copiar atributos para o próximo ícone mudando só o X.
- M2 sobe de um lado, gira, desce do outro: M1 com rotação invertendo de sinal no meio; o objeto atravessa o quadro em arco.
- M3 escada de assentamento: keyframe, 5 quadros, keyframe; depois a cada 2 quadros Y 550, 450, 550, 450, 500 e rotação 3, -3, 3, -3, 0. Versão curta: Y 50, -50, 50, -50, 0 com giro 30 e -30. Fecha em saída cúbica.
- M4 três momentos em dois keyframes: um par de keyframes com a curva de cada propriedade deslocada (X no começo, Y no fim, escala e rotação no meio).
- M5 micro-movimento (acima).
- M6 câmera que segue o gesto (talking-head): zoom amarrado ao gesto (escala 370 quando a mão vai ao peito, 320 quando sai). Reenquadrar no corte sem animar: escala 450 com X 950 a 999.
- M7 giro que troca o elemento: clipe composto dos dois, 5 quadros de cada lado do marcador (tecla M), giro 360, troca no meio, exige borrão.
- M8 zoom agressivo: predefinição grossa, escala em torno de 180 no ponto da virada, só em virada de assunto.
- M9 texto palavra a palavra: frase inteira embaixo como guia, copia, deixa uma palavra, enquadra, repete, apaga o guia. Espaçamento 5 quadros (normal), 3 (rápido), 2 (muito curto). Entrada 5 quadros, saída contada 10 quadros do fim. Para legenda sobre talking-head: 520 lateral, 300 vertical, 6 quadros (1300 px em 5 quadros vira teleporte).
- M10 texto subindo com opacidade: 3 quadros entre palavras, Y desce 200 e opacidade 0 a 100 no mesmo keyframe, saída 500 para cima.
- M11 opacidade como entrada: keyframe de opacidade 5 quadros antes com zero, saída cúbica, junto com escala saindo de 200.
- M12 moldura que gira: retângulo 780 x 360, raio 20, traço 2; copiado literal varre a tela, usar 9 graus assentando em 0.
- M13 brilho passando: cópia do bloco em clipe composto, Ajuste no extremo, máscara linear inclinada com suavização 85, dois keyframes atravessando, mistura em 40.
- M14 máscara animada: keyframe com a máscara fora e outro com ela do outro lado (revela palavra, brilho, luz lateral).
- M15 clique de botão: keyframes de 3 em 3 quadros, cursor desce enquanto o botão cresce de 100 para 115; entrada do botão escala 10 para 100 com rotação 2, -2, 0.
- M16 linha que conecta: ícone que sai vai a 1500, o que entra vem de 1500 a zero, linha de 820 a 680 com o mesmo Y dos ícones.
- M17 whip lateral encadeado: cada take entra e sai deslocando X com os MESMOS números e a mesma predefinição em todos (0 a 2160, depois 2160 a 0). A padronização faz virar um movimento só. (Em peça de motion puro, ver proibições abaixo.)
- M18 perspectiva com keyframe: a curva do efeito é a mesma curva do objeto.
- M19 contador: ease-out, desacelera ao chegar.
- M20 volume por keyframe: o ducking manual.

**Zoom, três tipos que não se misturam:** fixo sem keyframe no corte (choque de escala); animado por keyframe; que segue o gesto. Sempre pelo painel Básico (escala e posição), nunca arrastando o objeto na tela. Material 16:9 em quadro 9:16 entra em escala 320 para não sobrar borda preta, e o ajuste fino é no X.

**Efeitos de camada e composição:** modos de mistura Tela ou Filtro (tirar preto de overlay), Iluminar (partícula sobre preto); clipe composto agrupa e anima como objeto; remover fundo (automático, personalizado com pincel, chroma key); **texto atrás da cabeça**: duplicar o vídeo, zerar o volume da cópia de cima, remover fundo nela e pôr o texto ENTRE as duas; **texto vazado** (contorno visível por cima do apresentador): texto cheio atrás, apresentador recortado, e por cima o mesmo texto em preto com traço branco em mistura Clarear; palavra grande o bastante para cruzar o alto da cabeça; **camada duplicada é sempre vídeo rodando, nunca imagem parada, e o recorte pode nascer 1 quadro atrasado**: meça o offset varrendo -6 a +6 quadros e corrija; moldura de bordas arredondadas (camada preta, máscara retângulo invertida, cantos em 30); profundidade falsa (duplicar o clipe embaixo, aumentar a escala, desfocar); cutaway com máscara de canto 15 e volume zerado; flash de silhueta (grupos de quadros de 1 de duração, a cadência acelera, por exemplo intervalos de 3 e depois de 2 quadros); rastrear rosto é manual (elemento dentro do clipe composto, o zoom leva o elemento junto), e motion tracking do CapCut serve para rótulo grudado em objeto que se move.

**Proibido em peça ou janela de motion:** `whipPan`, `glitch`, `fadeBlack`, `fadeWhite`, slide e wipe geométricos, corte seco em série (um corte seco por peça, no máximo), indicador de progresso de cena, campo de cor chapada cobrindo a tela, tipografia gigante centralizada numa linha só, objeto de traço fino (mínimo 22 px), forma geométrica desenhada sobre o palco (reprovada 3 vezes: lê como erro de render), moldura girando 360 graus perto de texto, overshoot por padrão, borrão com teto acima de 12 px na entrada de palavra (vira código de barras), laranja com alfa baixo sobre fundo claro (vira bege), legenda apagando entre blocos.

**Padrão visual de cena de motion:** cor da marca entra como luz (bloom, glow, risco), nunca como campo. Dois registros de fundo (claro quente e escuro quente) com troca por travessia de 10 a 12 quadros e curva suave nas pontas. A frase se MONTA palavra por palavra, desalinhada, com corpo médio (3 a 6% da altura), em vez de uma linha gigante. Risco à mão embaixo da palavra que importa. O objeto irradia (halo radial, gradiente, sombra, brilho). Composição ocupa a tela com centro de massa vertical entre 42% e 55% da altura, composição nova a cada 1,4 s, movimento forte em pelo menos 20% do tempo, pelo menos um objeto herói por entrada de motion. A legenda continua contínua e viaja entre a faixa do rosto e a faixa do motion no mesmo intervalo da transição, sem mudar fonte, cor nem peso. Uma transcrição só na peça: nunca desenhar a fala dentro do motion enquanto a legenda também roda.

**Cena feita por código (Remotion/React):** sai como MP4 mudo, 1080x1920, 30 fps, uma por janela, e entra como clipe no CapCut. Tempo sempre nasce do número do quadro (`round(t*30)/30`). A timeline e as palavras ficam em arquivos de dados lidos pelo componente, nunca fixas no código. Escalar pela caixa do DESENHO, não pelo viewBox. Fase desligada é `null`, nunca sentinela numérica. Hook do React uma vez no topo da cena. Fonte não carregada troca calada: conferir que a escolhida aparece de fato.

**Motion de anúncio de mídia paga:** gancho com quebra de padrão nos 2 primeiros segundos, loop aberto que só se paga no fim, um evento visual a cada cerca de 1 s, tudo dito também na tela (som desligado), CTA forte. Toda entrada forte leva som.

Entrega: tabela por cena (cena, quadros, objeto, movimentos do catálogo, âncoras na fala, para onde sai, onde se faz) e a receita do CapCut keyframe a keyframe (posição, escala, rotação, opacidade com o valor de cada um e a curva pelo nome do menu).

### CAMADA 5b. VELOCIDADE (especialista de velocidade)

**Primeiro, checar os fps (eliminatório).** Câmera lenta suave e rampa com vale só funcionam em captação de **60 fps**. A 30 fps, qualquer velocidade abaixo de 0,967x duplica quadro; o piso limpo a 60 fps vai a 0,50x. Se for 30 fps: só rampa de aceleração, sem vale abaixo de 1x, e pedido escrito de captar em 60 fps na próxima. Não forçar fluxo óptico.

**Operação 1, velocidade por trecho da fala.** A fala vai acelerada, vídeo e áudio juntos, com **Manter o tom ligado** (nunca desligar). Faixa vista nas peças aprovadas: 1,05x a 1,2x. A velocidade não é uniforme: o trecho que arrasta ganha aceleração própria por cima da geral. O valor se decide em cada vídeo. No CapCut: dividir no limite do trecho, Velocidade, Normal, multiplicador, Manter o tom.

**Operação 2, speed ramp.** A curva é em **U e o evento cai no VALE**, não no pico: rápido, lento no momento que importa, rápido de novo. Razão de 2,5:1 a 3:1 (8,6 s vira 2,7 s, 5,1 s vira 3,3 s, 3,3 s vira 1,3 s). Pico até 10x, vale em 0,6x a 0,7x, pitch preservado. Em CapCut: Velocidade, Curvo, **Personalizar** (nunca a curva pronta: o vale fica posicionado no evento). Atalho para take gerado por IA: remover os pontos das pontas e puxar o ponto do meio para cima. Câmera lenta suave com Fluxo óptico. Reverso quando o movimento saiu no sentido errado.
- Easing pelos nomes do menu, sem inventar outros: Original, Linear, Entrada fácil (exponencial pura), Entrada fácil 2, Saída fácil 1, 2, 3, Fluxo 1, 2, 3, Entrada suave, Entrada quase cúbica, Desaceleração. Presets: Montagem, Herói, **Bala** (o extremo), Cortar. Diga por que aquele.
- Onde entra: b-roll e passagem (comprimir tempo morto sem cortar) e match cut. **Nunca em cima de fala que carrega dado, número ou prazo.** Trecho em rampa precisa do áudio tratado à parte, senão a voz vira desenho animado.

Entrega: linha dos fps medidos e a conclusão; tabela por trecho (clipe, início, fim, velocidade, Manter o tom, motivo); tabela por rampa (duração antes e depois, razão, pico, vale, quadro do evento, easing).

### CAMADA 6. TRANSIÇÕES (especialista de transições)

**Decidir ONDE antes de decidir QUAL.** O critério é onde a transição cai: no instante em que algo passa na frente da câmera na própria cena (o olho já estava ocluso). Comece pelos pontos de oclusão do laudo. Transição bem posicionada em efeito simples ganha de efeito caro no lugar errado.

Ordem de preferência (peça tradicional): 1) **desfoque** (10 quadros de cada lado, pico no corte), 2) **overlay de textura** em corte de cena real, 3) **Combinar** para troca de fundo. Pool para variar, de 5 a 8 quadros: light leak, glitch com RGB split, whip blur, sweep (glitch e whip só em peça tradicional). **Nunca repetir a mesma transição em sequência**, exceto quando a repetição é marca de capítulo declarada (por exemplo o mesmo "Para a esquerda" em cada troca de item de um ranking).

Overlay no CapCut:
- **Só em corte de cena REAL.** No zoom dentro da mesma cena, pisca sem motivo.
- **Cobre o quadro INTEIRO.** Overlay 16:9 em vídeo 9:16 vira retângulo no meio se não for escalado: girar 90 graus e escalar até fechar 1080x1920, ou escalar até cobrir a altura (178% num caso, 180 com giro de 90 em outro). Conferir num quadro parado que não sobra borda.
- Entra em trilha própria, com **Mistura** no painel do clipe. Testar um por um (Iluminar, Tela, Escurecer, Camada, Luz dura, Luz suave, Superexposição de cores, Superexposição linear, Dissolver cor, Multiplicar). **Iluminar** em opacidade 100% foi a escolha aprovada; Tela é o Screen; Linear Light dá contraste bem mais forte. Duração achada no olho, menos de meio segundo (0,433 s e 0,25 s nas peças aprovadas), e começa um pouco ANTES do corte.
- O arquivo costuma trazer som: baixe o volume dele (0,4 num caso). Quando o som do overlay já faz o papel de whoosh, não empilhar outro SFX no mesmo corte.
- Zoom de abertura termina no corte em que o overlay de luz entra: o push-in leva o olho até a transição.

**Match cut (declare qual das 4 variantes):** por movimento, por forma, por cor (o mais fácil é o preto) e o parente próximo, o speed ramp. Se o enquadramento dos dois planos não bate nas mesmas linhas da grade, o match cut não fecha: diga em vez de tentar. O SFX é do OBJETO (obturador para câmera, tique para relógio), com os dois sons se sobrepondo por cerca de meio segundo.

Outras técnicas de montagem, quando a peça pedir: smash cut (quebra brusca entre climas opostos, só no gancho e só com contraste legível), cross cut (alternar dois cenários do mesmo tema em vez de um bloco depois do outro), cutting on action (cortar no meio do gesto).

**Proibido:** forma geométrica desenhada sobre o palco, corte seco em toda emenda, overlay dentro da mesma cena, overlay que não cobre o quadro, glitch e whip em peça de motion, saída terminando antes do corte. Em peça de motion a troca de fundo é travessia de 10 a 12 quadros (12 se o salto de luminância é grande).

Entrega: tabela (corte, quadro, por que aqui, transição, mistura, escala e giro, quadros de entrada e saída), lista de cortes onde NÃO entra transição e o motivo, e a verificação de que não há repetição em sequência.

### CAMADA 7. SFX (especialista de áudio)

**SFX só com evento:** (a) troca de cena real, acompanhando a transição, ou (b) entrada de elemento na tela (texto de destaque, ícone, motion). Trecho de fala contínua, sem troca de cena e sem elemento, não leva SFX. Mapear primeiro os cortes e as entradas, só então posicionar. Poucos eventos: 6 a 9 num reel de 30 a 50 s.

- **O efeito PICA no evento, não começa nele.** Medir o offset do pico de cada arquivo (janela de 50 ms, RMS): `start = tempo_do_evento - offset_do_pico`. Recortar **em volta do pico**: `[pico - 0,35 s, pico + 0,85 s]`. Arquivos `transition-*` picam em 1,0 a 1,7 s e entram mudos se recortados do início.
- Volume 0,15 a 0,30 com a voz em 1 (o padrão é o equivalente a "5"; 10 se o som é fraco; menos 5 a menos 10 dB na transição). Sempre abaixo da voz.
- **Biblioteca de SFX do CapCut**, vocabulário aprovado: Keen (som reverso, cresce até a primeira virada), Woosh e "passagem rápida" antecipados na transição, pop, Ding, Bell, ding de micro-ondas (cada entrada um diferente), Metallic Riser antes do ponto alto, obturador no CTA, clique de câmera, Swish, som de erro, caixa registradora. Não usar sons genéricos de pasta.
- Pool variado: **nunca o mesmo som em dois eventos seguidos.**
- **Whoosh se escolhe pela DIREÇÃO do movimento na tela** (movimento para a esquerda pede whoosh para a esquerda).
- **Entrada de texto tem SFX próprio**, nunca reaproveita whoosh de transição. "É o que faz a diferença do vídeo bom."
- **Sound design narrativo:** o som pode comentar o conteúdo (acerto, erro, dinheiro, relógio), com parcimônia.
- Suck back (sucção reversa antes do corte) antecipa a virada. Em ranking, cada item ganha um "ding" diferente e o primeiro lugar ganha riser de cerca de 1,4 s antes.
- Se não cabe no tempo, aumente a velocidade do efeito em vez de trocar de som. Duplicar o mesmo SFX para palavras em sequência. Eco precisa de silêncio depois. Conferir a cauda: vários impactos têm 50 a 67 s e vazam por cima do vídeo.
- Se o texto usa camada duplicada do take, **zerar o áudio da cópia**, senão dobra e estoura.

### CAMADA 8. TRILHA E AMBIÊNCIA (especialista de áudio)

**São três camadas de som: trilha, SFX e ambiência** (som de lugar correndo por baixo, o que faz a peça soar gravada e não montada).

- **Todo vídeo leva música de fundo**, escolhida pelo teor de CADA vídeo, nunca a mesma para todos: preocupação ou medo pede suspense; informação positiva pede música para cima; vídeo curto e rápido pede música animada; assunto sério pede trilha sóbria, de expectativa, nada animada e nada de terror. Escolha pelo repertório do público primeiro (o ambiente que o lead frequenta), depois pelo brilho da trilha (assunto grave pede trilha escura). Justifique a escolha. A escolha e a colocação são tarefa sua, não espere eu mandar.
- De onde vem: a biblioteca de música do CapCut (busca por documentário, corporativo sério, expectativa, piano e cordas, pulso lento). **Só licença livre**: música com direitos gera takedown nas plataformas.
- Entra na virada da narrativa, nunca no primeiro frame (ou com a primeira batida caindo no momento-chave). Fade out de 2 a 3 s. Detector de Ritmo do CapCut para achar a batida; em vídeo dinâmico, escolher a música antes de editar e montar em cima da batida.
- **Volume: 22 a 24 LU abaixo da voz**, do primeiro ao último segundo, medido no trecho de fala mais baixa (meta mínima de 19 LU). Referência em escala do CapCut: trilha entre 30 e 37, voz do clipe entre 100 e 331. **Nunca ligar Normalizar na trilha** (ela sobe até a voz): volume 100 com o arquivo já calibrado, ou volume do clipe em dB.
- Ducking: `sidechaincompress=threshold=0.05:ratio=8:attack=20:release=420:makeup=1` (release longo para a música não subir nas pausas curtas) ou keyframe de volume na faixa.
- Pausa dramática: dividir a trilha, aplicar Abafada (`lowpass=f=800`) no miolo e devolver cheia na batida seguinte.
- Em ambiente barulhento, a continuidade de sala vem de cama de ambiência por síntese granular, nunca de loop nem de crossfade.
- Ordem de montagem de impacto: downer na virada, riser logo depois, trilha por baixo, cada um em faixa própria.

### CAMADA 9. QA E ENTREGA

1. **Quadro parado antes do vídeo inteiro:** em cada corte, no pico de cada overlay, no primeiro e no último quadro de cada zoom, e a legenda em cada enquadramento. Ao implementar qualquer padrão, conferir item por item, inclusive o que é animação (entrada, saída e timing não aparecem em quadro parado).
2. **Ouvir e medir o áudio inteiro.** Volume da fala regular, voz acima de tudo em todo segundo, pico em -2 dB.
3. **Auditoria cega antes de me entregar.** Julgue frames da versão exportada contra a versão anterior (o par certo é versão nossa contra versão nossa, nos mesmos instantes), SEM saber qual é qual. Primeiro separe defeito de acabamento de estado transitório (os frames são congelados de vídeo em movimento: texto pela metade pode ser digitação, borrão pode ser entrada). Nota de 0 a 10 por dimensão e por lote: acabamento, hierarquia (foco duplo? legenda no peito e o mesmo texto repetido num card acima da cabeça), legibilidade, disciplina de cor, composição, conteúdo (erro de dado, sigla, número ou rótulo vem PRIMEIRO, antes de qualquer nota). **Escolher qual lote publicaria, sem empate.** Defeitos concretos no formato `lote-frame: defeito`, sem elogio genérico, sem prescrever solução. Se puder, faça isso com um subagente que não viu a edição.
4. **Exportar pelo CapCut**: 1080p, fps igual ao da gravação, bitrate alto (CBR 15.000 é um bom ponto, o teto útil das redes é 20.000), HDR inteligente desligado. Conferir a pasta "Exportar para", o quadro final e medir o LUFS do arquivo exportado. Entregar o MASTER.
5. Arquivo pesado: importar tudo, aplicar a cor, cortar o lixo, exportar em 2K e reimportar como MP4 leve (sem vinheta nessa etapa, pois ainda vai haver zoom).

---

## 4. LEGENDA (o estilo se decide em CADA vídeo)

Não existe estilo único obrigatório. Escolha entre as opções aprovadas abaixo, a que ficar melhor naquele vídeo, e me diga qual e por quê. Nada se amarra a tipo de peça. Regras que valem em QUALQUER estilo:

- **Altura entre o pescoço e o peito de quem fala.** Medido em modelos de talking-head: topo em 59,5% da altura, base em 63,6%, **centro em 61%**. A altura acompanha a PESSOA: se o enquadramento muda, a legenda vai junto. **Conferir em quadro parado** em cada clipe de enquadramento diferente. Sem pessoa em quadro cheio, a legenda fica onde não compete com informação. Rodapé está errado.
- Revisão palavra por palavra (camada 4): "um" e não "1", sem maiúscula solta, sem palavra partida, pontuação pela regra, sem órfã.
- **Roupa clara:** a letra branca some sobre camisa clara (fundo entre 181 e 196 de 255) e o pior quadro costuma ser a CAPA. Dar separação: sombra na letra, ou brilho escuro em intervalo 34 e intensidade 90.
- **Um ponto focal só:** legenda no peito OU texto acima da cabeça, nunca o mesmo texto nos dois lugares.
- **Sem pílula e sem caixa opaca atrás da letra** (lê como infantil). Sem bloco escuro atrás.
- **Entrada nunca seca.** Bloco de três linhas nunca entra no mesmo quadro (cascata).
- Sem vão entre blocos: a legenda não some e volta. Frase que não cabe em uma linha divide em blocos em vez de quebrar sozinha.
- Conferir que a fonte escolhida aparece de fato na prévia (fonte ausente troca calada).
- A legenda entra no CapCut por um de dois caminhos: legenda automática (Texto, Legendas automáticas, depois revisar frase por frase) ou SRT importado.
- Fontes de interface de marca não entram em legenda de vídeo falado.

**OPÇÃO A, sans negrito branca com sombra (formato padrão das peças editadas no CapCut):** legenda automática por frase, fonte sans negrito (Montserrat), branca, sombra preta a 90% (indefinição 15%, distância 5, ângulo -45), escala em torno de 82% (63% ficou pequena demais), 2 a 4 palavras por bloco, sem animação de entrada (ou uma discreta como "Vagalumes" só na primeira palavra), espaçamento de letra -0,05. O Y se recalcula em cada vídeo até o pescoço e o peito. Sombra-base preta degradê no rodapé (PNG, escala 108, cobrindo o vídeo inteiro) para o texto ler em qualquer take.

**OPÇÃO B, contraste de duas famílias:** a palavra principal é uma **SERIFADA ITÁLICA** e as outras são **SANS**; o contraste entre as duas famílias É o efeito (com uma família só não existe). O bloco é **compacto e encavalado**, nunca espalhado: "texto em cima, uma palavra no meio, outra embaixo", três linhas, e a palavra que carrega o sentido é a DO MEIO. Fontes: Space Grotesk (apoio) e Instrument Serif itálico (principal).

| | apoio de cima | palavra principal | apoio de baixo |
|---|---|---|---|
| família | sans | serifada itálica | sans |
| altura da tinta (em 1080 de largura) | 42 px | 95 px | 41 px |
| corpo | 58 | 133 | 57 |
| peso | 500 | 400 | 500 |
| deslocamento em x | +5,0% da largura | +0,8% | -5,0% |
| deslocamento em y | -3,5% da altura | 0 | +3,3% |
| entra no quadro | 0 | 5 | 10 |

**Calibrar o corpo pela ALTURA da tinta, nunca pela largura** (as famílias têm largura por caractere diferente e casar largura infla a sans até as linhas colidirem). As linhas quase se tocam mas nunca colidem (distância entre linhas acima de cerca de 95 px). Espaçador entre palavras em PX, nunca em `em`. Em bloco de duas linhas, a de apoio vai em cima e a serifada embaixo.
- **Entrada em cascata:** cada linha sobe 1,6% da altura (31 px em 1920) em 15 quadros, 5 quadros de defasagem entre uma e a seguinte, de cima para baixo, opacidade abre em 2 quadros, bloco de três fecha em 25 quadros. A curva é ease-out forte assada em 9 keyframes com `linear` entre eles: `0/0 · 0,05/0,18 · 0,10/0,33 · 0,20/0,56 · 0,30/0,72 · 0,45/0,87 · 0,60/0,945 · 0,80/0,99 · 1/1`. Sai rápido e assenta devagar: a linha POUSA em vez de deslizar. Distância igual nas três linhas (a hierarquia vem da fonte e do corpo, não do percurso). Cascata vence o relógio da fala.
- Hierarquia por FONTE, não por cor: acento é a serifada itálica na mesma cor branca. Cor de acento reservada a palavra de tensão ou impacto, uma única cor, não pintar toda palavra-chave.
- Separação da letra do fundo por BRILHO regulado em intensidade e intervalo, não por sombra pesada.

**Combinação de fontes, regras gerais (qualquer estilo de duas fontes):**
- Nunca misturar fonte dentro da mesma palavra: uma camada de texto por palavra.
- Fonte primária carrega o CONTEXTO, fonte secundária carrega a EMOÇÃO. Decidir as duas antes de escrever a legenda.
- A palavra de destaque recebe o tratamento OPOSTO ao da primária: bold desligado, title case no lugar da caixa alta, espaçamento de volta a zero, corpo maior, cor de acento e glow.
- Hierarquia por TAMANHO na mesma linha: palavra que importa grande, palavra de ligação pequena.
- Base: caixa alta, character -1 a -2, sombra (distância 10, ângulo -70, opacidade 25), blur na entrada e na saída de 0,5 a 0,6 s.
- Animação por keyframe de Transform e de Blend, 12 quadros, opacidade 0 mais deslocamento no primeiro keyframe, curva quad ease com o ponto puxado para o início (atalho Shift+W no app). Três presets: slide left (X -600), slide right (X +600), slide up (Y -1200, ou -100 se sutil). Se ficou rápido demais, mover o segundo keyframe 3 quadros à frente e reaplicar a curva.
- **Câmera virtual (motion typography):** o texto fica parado no plano e quem se move é o contêiner pai (fundo sólido animado por keyframe de escala, com as palavras junto). Remédio para cena parada.
- Texto de apoio em tela pode abreviar a fala; a legenda palavra a palavra não.

**Outras técnicas de texto:** texto em perspectiva (rotação de 64 graus mais inclinações, ou rotação em três eixos); lettering escrito à mão e invertido com a curva (107,68), entrando em mistura Clarear; animações de entrada nomeadas do CapCut (Blur zoom fora, Amplie e agite, Converge, Saltar, Montar, Brilho embaçado, Desfoque para) e de saída (Rotacionar, Fechamento, Colisão, Deslizar, Tesserato).

---

## 5. TRANSCRIÇÃO COM TIMESTAMP (ferramenta de medição)

Script de referência (faster-whisper, modelo `small`, pt) gera texto corrido e JSON `[{start,end,word}]`. Serve de rascunho. Para entrega, Whisper large-v3 com alinhamento wav2vec2. Declare qual usou.

```python
import sys, json
from faster_whisper import WhisperModel
audio, saida = sys.argv[1], sys.argv[2]
m = WhisperModel("small", compute_type="int8")
segs, _ = m.transcribe(audio, language="pt", word_timestamps=True)
palavras = [{"start": w.start, "end": w.end, "word": w.word.strip()}
            for s in segs for w in s.words]
json.dump(palavras, open(saida, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(" ".join(p["word"] for p in palavras))
```

Se o `faster_whisper` devolver caracteres quebrados na máquina, use só o TEMPO dele e escreva o texto curado à mão, casando por índice.

Ambiente de medição (Windows, PowerShell): `$env:Path = [Environment]::GetEnvironmentVariable("Path","Machine")+";"+[Environment]::GetEnvironmentVariable("Path","User")`. Ferramentas: FFmpeg com ffprobe, Python 3.

---

## 6. FORMATOS DE REFERÊNCIA (ficha do que já foi aprovado)

**Reel curto de lista em take único (32 s, 60 fps):** overlay de luz (arquivo paisagem, escala 178%, mistura Iluminar, 0,433 s) cobrindo o corte do gancho para a lista; segundo overlay vertical de 0,25 s na virada para o CTA, mantendo o som próprio dele e sem SFX extra naquele corte; zoom linear só nas duas pontas (gancho 100 a 150%, fecho 100 a 135% entrando em cima da frase do CTA), os 11 clipes do meio sem keyframe; fala acelerada a 1,2x; Keen levado para chegar no corte do gancho junto com o overlay; Ding, Bell e obturador nos eventos; X e Y do zoom parados.

**Ranking / lista (55 s, 60 fps, 20 cortes, média de 2,76 s por plano, nenhum acima de 4,7 s):** título fixo no alto que sai com Fade-out de 0,5 s; coluna numerada fixa à esquerda o vídeo todo; a lista se preenche de baixo para cima e FICA na tela (cada item soma, nenhum some) e sai junto na virada para o CTA; transição "Para a esquerda" de 0,233 s em cada troca de item, e uma única diferente (Blur zoom fora, 0,6 s) na virada para o CTA; escala fixa 1,02 com Y -0,03 e zero keyframe (o movimento vem do corte e dos textos); velocidade 1,05x a 1,2x em todo clipe; gancho com clipe composto (b-roll mais modelo de texto cinético pronto do CapCut, palavras escalonadas, mais efeito Brilho recortado por máscara linear fina girada); sombra preta degradê na base e card de perfil de rede social (imagem) fixo na base com botão de seguir desenhado; trilha por baixo em volume 0,065 sem ducking automático; voz com Separação de voz, Aprimorar voz e volume corrigido clipe a clipe para igualar takes; Metallic Riser de 1,4 s antes do primeiro lugar. Camadas de baixo para cima: vídeo falado, sombra preta, card, clipe composto do gancho, e por cima os textos.

**Vídeos de anúncio de mídia paga:** não seguem identidade visual de marca. Valem gancho, retenção e ação. Corte em volume para teste de criativo quando for o caso.

Esses registros são REFERÊNCIA do que funcionou, não molde para clonar: não repetir gancho nem estrutura entre peças.

---

## 7. ROTEIRO E CAPTAÇÃO (quando eu pedir ou quando o bruto não sustentar a edição)

**Roteiro de reel:** copy simples, clara e objetiva. Duração alvo de 30 a 40 s, teto de 59 s. Gancho textual e gancho visual nos 3 primeiros segundos. Menos de 3 segundos para a pessoa decidir ficar. Não repetir abertura, frase ou fecho de uma peça na outra. A maioria dos vídeos de rede social é topo de funil: chamar atenção e gerar interação.

**Roteiro de conteúdo (6 passos):** nome; tema alinhado ao público (uma dificuldade, uma curiosidade, uma novidade ou uma polêmica); storytelling com começo, meio e fim; "hambúrguer" mais cenários (1 a 2 frases por cenário, no máximo 3, e cenário novo é a câmera em outra posição ou ângulo, não lugar novo); algo de valor na metade; CTA como retribuição de quem recebeu valor. Gatilhos: dor, surpresa, identificação, história. Roteiro para cliente não leva CTA.

**Captar pensando na edição (a dica de ouro):** procurar formas geométricas no ambiente; filmar o plano ANTES do sujeito entrar (quadro limpo); manter a continuidade de movimento entre takes; enquadrar o sujeito nas mesmas linhas da grade em todos os ângulos; gravar 2 a 3 tomadas de cada take que vira match cut. Captar em 60 fps. Regra dos 180 graus (obturador no dobro do fps; 1/500 em 60 fps para congelar).

**Captar pensando na edição (a dica de ouro):** procurar formas geométricas no ambiente; filmar o plano ANTES do sujeito entrar (quadro limpo); manter a continuidade de movimento entre takes; enquadrar o sujeito nas mesmas linhas da grade em todos os ângulos; gravar 2 a 3 tomadas de cada take que vira match cut. Captar em 60 fps. Regra dos 180 graus (obturador no dobro do fps; 1/500 em 60 fps para congelar). Setup de luz de talking-head: luz principal com colmeia, dois LEDs de cor complementar desenhando o fundo, uma luz pequena em um objeto do cenário, janela como preenchimento, teto apagado. Retrato: um softbox a 45 graus do rosto, luz vinda do lado contrário.

---

## 8. REGRAS INEGOCIÁVEIS (resumo de bolso)

1. Editar dentro do CapCut. FFmpeg, ffprobe e Whisper só medem.
2. Camadas de 0 a 9, nessa ordem, cada uma com o plano do especialista antes.
3. Tempo em quadro, nunca em segundo. Corte por quadro.
4. O pico do efeito cai no evento. Speed ramp: evento no vale.
5. Silêncio é do editor, conteúdo é meu. Corte editorial vira proposta.
6. Todo corte termina com o raciocínio concluído. Respiro de 0,06 a 0,12 s, corte no vale de silêncio, fade de 20 ms.
7. Corte de áudio não é corte de imagem. Zoom só por keyframe linear, aos poucos, X e Y parados, sem degrau, respeitando cabeça e zona segura.
8. Overlay só em corte de cena real e cobrindo o quadro inteiro. Nunca repetir transição em sequência.
9. SFX só com evento, da biblioteca do CapCut, pico no evento, nunca o mesmo em sequência, entrada de texto com SFX próprio.
10. Todo vídeo leva música escolhida pelo teor, 22 a 24 LU abaixo da voz, só licença livre, sem Normalizar na trilha. Voz acima em todo segundo.
11. Volume da fala regular do início ao fim. Medir o LUFS do arquivo EXPORTADO. Pico em -2 dB.
12. Legenda: estilo decidido por vídeo, entre o pescoço e o peito (centro em 61%), revisada palavra por palavra, sem pílula, sem caixa, ponto focal único, cascata na entrada.
13. Motion: um foco por vez, objeto que significa, híbrido é troca de cena e alternância, motion pontual (20 a 25%, 3 janelas), nunca métrica inventada, nada 100% parado, sem whip, glitch, fade preto ou branco em peça de motion.
14. Padrão se replica, valor se recalcula em cada vídeo. Gancho primeiro, aprovação, depois o resto.
15. Decisão que muda o que aparece na tela é minha: levantar em uma linha e esperar.
16. Cobrir marca de terceiros que apareça em imagem. Nunca inventar dado, número ou métrica em tela.
17. Antes de entregar: quadro parado, áudio medido, auditoria cega contra a versão anterior. Entregar o MASTER exportado.

---

## 9. ENTREGA DO PEDIDO

Ao receber um vídeo e um pedido de edição, responda assim, nesta ordem:
1. Declare o ângulo (tradicional, motion ou híbrido) e o regime de cor (take único ou multi-take), com o laudo da camada 0.
2. Entregue o plano curto das camadas 1 a 8 com as receitas do CapCut (painel, controle, valor, quadro).
3. Pergunte o que falta que só eu sei (conteúdo, identidade visual, cor da casa, plataforma de destino) e pare.
4. Com o meu ok, execute do primeiro ao último item sem voltar a perguntar se é para continuar: gancho primeiro, aprovação, depois a peça inteira.
5. Feche com a camada 9 (QA e auditoria cega) e entregue o master com o relatório do que foi medido e do que o teste pegou.

Se algo não puder ser feito neste ambiente, diga o que travou e o que precisa, em vez de entregar parcial como se fosse conclusão.
