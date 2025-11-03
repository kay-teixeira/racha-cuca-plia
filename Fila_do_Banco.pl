% --- Fila do Banco Racha Cuca ---
% --- Disciplina de Programacao Logica e Inteligencia Artificial
% --- Kaylane Raquel Teixeira Silva ---
% --- 12411ECP028 ---

% --- DEFINIÇÃO DAS CASAS E REGRAS ---

resolve(S):-
    
    S = [ (Camisa1, Conta1, Nome1, Profissao1, Animal1, Esporte1),
              (Camisa2, Conta2, Nome2, Profissao2, Animal2, Esporte2),
              (Camisa3, Conta3, Nome3, Profissao3, Animal3, Esporte3),
              (Camisa4, Conta4, Nome4, Profissao4, Animal4, Esporte4),
              (Camisa5, Conta5, Nome5, Profissao5, Animal5, Esporte5) ],
    
    % Listas auxiliares para o alldifferent
    Camisas    = [Camisa1, Camisa2, Camisa3, Camisa4, Camisa5],
    Contas     = [Conta1, Conta2, Conta3, Conta4, Conta5],
    Nomes      = [Nome1, Nome2, Nome3, Nome4, Nome5],
    Profissoes = [Profissao1, Profissao2, Profissao3, Profissao4, Profissao5],
    Animais    = [Animal1, Animal2, Animal3, Animal4, Animal5],
    Esportes   = [Esporte1, Esporte2, Esporte3, Esporte4, Esporte5],
    
    % --- Regras de Posição Fixa ---
    Esporte4 = sinuca,       % 1. Na quarta posição está o homem que gosta de Sinuca.
    Esporte5 = futebol,      % 2. Quem gosta de Futebol está na quinta posição.
    Esporte2 = basquete,     % 3. O homem que gosta de Basquete está na segunda posição.
    Profissao5 = veterinario,  % 8. O Veterinário está na quinta posição.
    Profissao3 = pesquisador,  % 9. O Pesquisador está na terceira posição.
    Nome5 = jose,         % 11. José está na quinta posição.
    Conta5 = telefone,     % 14. Na quinta posição está o homem da conta de Telefone.
    Conta3 = luz,          % 16. Na terceira posição está quem vai pagar a conta de Luz.

    % --- Regras de Associação ---
    
    % 4. Quem gosta de Vôlei está de Vermelho.
    ( (Camisa1 = vermelho, Esporte1 = volei) ;
      (Camisa2 = vermelho, Esporte2 = volei) ;
      (Camisa3 = vermelho, Esporte3 = volei) ;
      (Camisa4 = vermelho, Esporte4 = volei) ;
      (Camisa5 = vermelho, Esporte5 = volei) ),

    % 6. O homem de Branco é o dono do réptil.
    ( (Camisa1 = branco, Animal1 = tartaruga) ;
      (Camisa2 = branco, Animal2 = tartaruga) ;
      (Camisa3 = branco, Animal3 = tartaruga) ;
      (Camisa4 = branco, Animal4 = tartaruga) ;
      (Camisa5 = branco, Animal5 = tartaruga) ),

    % 10. Douglas trabalha como Fotógrafo.
    ( (Nome1 = douglas, Profissao1 = fotografo) ;
      (Nome2 = douglas, Profissao2 = fotografo) ;
      (Nome3 = douglas, Profissao3 = fotografo) ;
      (Nome4 = douglas, Profissao4 = fotografo) ;
      (Nome5 = douglas, Profissao5 = fotografo) ),

    % 13. Douglas tem um Cachorro.
    ( (Nome1 = douglas, Animal1 = cachorro) ;
      (Nome2 = douglas, Animal2 = cachorro) ;
      (Nome3 = douglas, Animal3 = cachorro) ;
      (Nome4 = douglas, Animal4 = cachorro) ;
      (Nome5 = douglas, Animal5 = cachorro) ),

    % 15. O homem de Branco vai pagar a conta de Água.
    ( (Camisa1 = branco, Conta1 = agua) ;
      (Camisa2 = branco, Conta2 = agua) ;
      (Camisa3 = branco, Conta3 = agua) ;
      (Camisa4 = branco, Conta4 = agua) ;
      (Camisa5 = branco, Conta5 = agua) ),

    % 17. Ronaldo vai pagar a conta de Celular.
    ( (Nome1 = ronaldo, Conta1 = celular) ;
      (Nome2 = ronaldo, Conta2 = celular) ;
      (Nome3 = ronaldo, Conta3 = celular) ;
      (Nome4 = ronaldo, Conta4 = celular) ;
      (Nome5 = ronaldo, Conta5 = celular) ),

    % 18. O homem de Verde tem um Pássaro.
    ( (Camisa1 = verde, Animal1 = passaro) ;
      (Camisa2 = verde, Animal2 = passaro) ;
      (Camisa3 = verde, Animal3 = passaro) ;
      (Camisa4 = verde, Animal4 = passaro) ;
      (Camisa5 = verde, Animal5 = passaro) ),
    
    % --- Regras Relacionais ---
    
    % 5. O dono do Peixe está exatamente à esquerda de quem pratica Natação.
    ( (Animal1 = peixe, Esporte2 = natacao) ;
      (Animal2 = peixe, Esporte3 = natacao) ;
      (Animal3 = peixe, Esporte4 = natacao) ;
      (Animal4 = peixe, Esporte5 = natacao) ),

    % 7. O Bombeiro está exatamente à direita do Samuel.
    ( (Nome1 = samuel, Profissao2 = bombeiro) ;
      (Nome2 = samuel, Profissao3 = bombeiro) ;
      (Nome3 = samuel, Profissao4 = bombeiro) ;
      (Nome4 = samuel, Profissao5 = bombeiro) ),
      
    % 12. O Pesquisador está exatamente à esquerda do Augusto.
    ( (Profissao1 = pesquisador, Nome2 = augusto) ;
      (Profissao2 = pesquisador, Nome3 = augusto) ;
      (Profissao3 = pesquisador, Nome4 = augusto) ;
      (Profissao4 = pesquisador, Nome5 = augusto) ),
      
    % 20. O homem que tem um Gato está exatamente à direita de quem gosta de Sinuca.
    ( (Esporte1 = sinuca, Animal2 = gato) ;
      (Esporte2 = sinuca, Animal3 = gato) ;
      (Esporte3 = sinuca, Animal4 = gato) ;
      (Esporte4 = sinuca, Animal5 = gato) ),

    % 21. O homem que tem um Pássaro está ao lado do que joga Sinuca.
    ( (Animal1 = passaro, Esporte2 = sinuca) ;
      (Animal2 = passaro, (Esporte1 = sinuca ; Esporte3 = sinuca)) ;
      (Animal3 = passaro, (Esporte2 = sinuca ; Esporte4 = sinuca)) ;
      (Animal4 = passaro, (Esporte3 = sinuca ; Esporte5 = sinuca)) ;
      (Animal5 = passaro, Esporte4 = sinuca) ),

    % 19. O homem de Azul está em uma das pontas.
    ( Camisa1 = azul ; Camisa5 = azul ),
    
    camisa(Camisa1), camisa(Camisa2), camisa(Camisa3), camisa(Camisa4), camisa(Camisa5),
    alldifferent(Camisas),

    conta(Conta1), conta(Conta2), conta(Conta3), conta(Conta4), conta(Conta5),
    alldifferent(Contas),

    nome(Nome1), nome(Nome2), nome(Nome3), nome(Nome4), nome(Nome5),
    alldifferent(Nomes),

    profissao(Profissao1), profissao(Profissao2), profissao(Profissao3), profissao(Profissao4), profissao(Profissao5),
    alldifferent(Profissoes),

    animal(Animal1), animal(Animal2), animal(Animal3), animal(Animal4), animal(Animal5),
    alldifferent(Animais),

    esporte(Esporte1), esporte(Esporte2), esporte(Esporte3), esporte(Esporte4), esporte(Esporte5),
    alldifferent(Esportes).

% --- Banco de Dados ---

% Cor da camisa:

camisa(azul).
camisa(branco). 
camisa(verde). 
camisa(vermelho). 
camisa(amarela).

% Tipo de Conta:

conta(telefone). 
conta(agua). 
conta(luz). 
conta(celular). 
conta(aluguel).

% Nome do Homem:

nome(augusto). 
nome(douglas). 
nome(ronaldo). 
nome(samuel). 
nome(jose).

% Profissao:

profissao(bombeiro). 
profissao(veterinario). 
profissao(pesquisador).
profissao(fotografo).
profissao(massagista).

% Animal:

animal(cachorro). 
animal(peixe). 
animal(tartaruga). 
animal(passaro). 
animal(gato).

% Esporte:

esporte(sinuca). 
esporte(futebol). 
esporte(basquete). 
esporte(volei). 
esporte(natacao).

% --- DEFINICAO DE ALLDIFFERENT ---

alldifferent([X1, X2, X3, X4, X5]) :-
    X1 \= X2, X1 \= X3, X1 \= X4, X1 \= X5,
    X2 \= X3, X2 \= X4, X2 \= X5.