programa
{
	inclua biblioteca Graficos --> g
	inclua biblioteca Teclado --> t
	inclua biblioteca Util --> u

	// Configurações do jogo
	const inteiro LARGURA = 600
	const inteiro ALTURA = 400
	const inteiro TAMANHO_CELULA = 20
	
	// Posições da cobra (vetores para corpo)
	inteiro x[100], y[100]
	inteiro tamanho_cobra = 3
	inteiro direcao = 1 // 0:Subir, 1:Direita, 2:Baixo, 3:Esquerda

	// Posição da comida
	inteiro comida_x = 200, comida_y = 200

	funcao inicio()
	{
		// Tente iniciar o modo gráfico primeiro
		g.iniciar_modo_grafico(verdadeiro)
		g.definir_dimensoes_janela(LARGURA, ALTURA)
		g.definir_titulo_janela("Jogo da Cobrinha")
		
		// Inicializa a posição inicial da cobra
		para(inteiro i = 0; i < tamanho_cobra; i++){
			x[i] = 100 - (i * TAMANHO_CELULA)
			y[i] = 100
		}

		enquanto(nao t.tecla_pressionada(t.TECLA_ESC))
		{
			desenhar()
			controles()
			logica()
			u.aguarde(100) // Velocidade do jogo
		}
	}

	funcao controles()
	{
		// Define a direção mas impede que a cobra volte de ré
		se (t.tecla_pressionada(t.TECLA_W) e direcao != 2) direcao = 0
		se (t.tecla_pressionada(t.TECLA_D) e direcao != 3) direcao = 1
		se (t.tecla_pressionada(t.TECLA_S) e direcao != 0) direcao = 2
		se (t.tecla_pressionada(t.TECLA_A) e direcao != 1) direcao = 3
	}

	funcao logica()
	{
		// Move o corpo: cada pedaço assume o lugar do anterior
		para(inteiro i = tamanho_cobra - 1; i > 0; i--)
		{
			x[i] = x[i-1]
			y[i] = y[i-1]
		}

		// Move a cabeça conforme a direção atual
		se(direcao == 0) y[0] -= TAMANHO_CELULA
		se(direcao == 1) x[0] += TAMANHO_CELULA
		se(direcao == 2) y[0] += TAMANHO_CELULA
		se(direcao == 3) x[0] -= TAMANHO_CELULA

		// Verifica se a cobra comeu a maçã
		se(x[0] == comida_x e y[0] == comida_y)
		{
			tamanho_cobra++
			// Sorteia nova comida dentro da grade
			comida_x = u.sorteia(0, (LARGURA/TAMANHO_CELULA) - 1) * TAMANHO_CELULA
			comida_y = u.sorteia(0, (ALTURA/TAMANHO_CELULA) - 1) * TAMANHO_CELULA
		}

		// Reinicia se bater na parede
		se(x[0] < 0 ou x[0] >= LARGURA ou y[0] < 0 ou y[0] >= ALTURA)
		{
			tamanho_cobra = 3
			x[0] = 100
			y[0] = 100
			direcao = 1
		}
	}

	funcao desenhar()
	{
		g.definir_cor(g.COR_BRANCO)
		g.limpar()

		// Desenha a comida (Vermelha)
		g.definir_cor(g.COR_VERMELHO)
		g.desenhar_retangulo(comida_x, comida_y, TAMANHO_CELULA, TAMANHO_CELULA, falso, verdadeiro)

		// Desenha o corpo da cobra (Verde)
		g.definir_cor(g.COR_VERDE)
		para(inteiro i = 0; i < tamanho_cobra; i++)
		{
			g.desenhar_retangulo(x[i], y[i], TAMANHO_CELULA, TAMANHO_CELULA, falso, verdadeiro)
		}
		
		g.renderizar()
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 2590; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */