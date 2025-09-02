// João Pedro Pereira Marques - 180746-2024
void main() {
  // PSimulação dos 12 primeiros meses
  int jovens = 2;
  int adultos = 0;
  int mes = 0;

  print("=== Simulação de População de Coelhos ===");

  for (mes = 1; mes <= 12; mes++) {
    // Jovens viram adultos
    adultos += jovens;

    // Adultos geram novos jovens (cada casal gera um casal novo)
    jovens = adultos;

    // População total
    int total = jovens + adultos;

    print(
      "Fim do Mês $mes: População de coelhos: $total, Jovens: $jovens, Adultos: $adultos",
    );
  }

  // Predação após os 12 meses
  print("\n=== Predação Iniciada (após mês 12) ===");

  for (mes = 13; mes <= 20; mes++) {
    // Aplica predação (reduz 75% da população total)
    int total = jovens + adultos;
    total = (total * 0.25).toInt(); // sobra apenas 25%

    // Vamos supor que a predação afeta proporcionalmente jovens e adultos
    jovens = (jovens * 0.25).toInt();
    adultos = (adultos * 0.25).toInt();

    print(
      "Fim do Mês $mes: População de coelhos: $total, Jovens: $jovens, Adultos: $adultos",
    );
  }
}
