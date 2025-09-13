import input.{input}
import gleam/list
import gleam/float
import gleam/int

 pub type Jogador {
  Jogador(nome: String, time: String, posicao: String, valor: Float)
}



pub fn criar_jogador() -> Jogador {
        let assert Ok(nome) = input(prompt: ">1 ")
        let assert Ok(time) = input(prompt: "2 ")
        let assert Ok(posicao) = input(prompt: "> 3 ")
        let assert Ok(valor) = input(prompt: ">4 ")

        let assert Ok(float_converte) = float.parse(valor)
    Jogador(nome: nome, time: time, posicao: posicao, valor: float_converte)
}

pub fn filtro(jogadores: List(Jogador)) {
    let assert Ok(nome_jogador) = input("Qual jogador você busca?")
    list.filter(jogadores, fn(jogador){jogador.nome == nome_jogador})
}

pub fn main() -> Nil {
    let assert Ok(numero_jogadores) = input(prompt: "Quantos jogadores voce quer adicionar?")
    let assert Ok(x) = int.parse(numero_jogadores)

    let jogadores = list.map(list.range(0, x-1), fn(_) {criar_jogador()})

    
    echo jogadores
    echo filtro(jogadores)
Nil
}
