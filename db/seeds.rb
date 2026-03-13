# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Limpando recomendações antigas..."
Recommendation.destroy_all

cities_data = [
  # --- SALVADOR ---
  # Restaurantes
  { city: "Salvador", category: "Restaurante", name: "Soho", description: "Japonês sofisticado na Bahia Marina com deck sobre o mar." },
  { city: "Salvador", category: "Restaurante", name: "Dona Mariquita", description: "Cozinha patrimonial do recôncavo no Rio Vermelho; pratos raros da cultura baiana." },
  { city: "Salvador", category: "Restaurante", name: "Casa de Tereza", description: "Gastronomia baiana legítima em um casarão decorado por artistas locais no Rio Vermelho." },
  { city: "Salvador", category: "Restaurante", name: "Cuco Bistro", description: "Culinária regional refinada no Pelourinho, famoso pela cachaçaria própria e carnes de sol." },
  { city: "Salvador", category: "Restaurante", name: "Restaurante do Senac", description: "Museu-escola gastronômico com o mais completo buffet de comida típica no Pelourinho." },
  # Bares
  { city: "Salvador", category: "Bar", name: "O Cravinho", description: "Taverna histórica no Pelourinho famosa pelas infusões de cachaça com cravo e mel." },
  { city: "Salvador", category: "Bar", name: "Bar de Tati", description: "Reduto raiz na Saúde, famoso pelos petiscos premiados e cerveja sempre gelada." },
  { city: "Salvador", category: "Bar", name: "A Marujada", description: "Bar cultural no Santo Antônio Além do Carmo com rodas de samba e vista pro mar." },
  { city: "Salvador", category: "Bar", name: "Aboca Centro de Artes", description: "Misto de galeria e bar no Centro Histórico, vibe única com performances ao vivo." },
  { city: "Salvador", category: "Bar", name: "Boteco do França", description: "Escondido em um beco no Rio Vermelho, é o favorito dos boêmios locais." },
  # Baladas
  { city: "Salvador", category: "Balada", name: "A Borracharia", description: "De dia borracharia, de noite um dos 'inferninhos' mais icônicos do Rio Vermelho." },
  { city: "Salvador", category: "Balada", name: "Eco Square", description: "Espaço aberto com containers, DJs de música eletrônica e público alternativo." },
  { city: "Salvador", category: "Balada", name: "Bombar", description: "Ambiente moderno no Rio Vermelho com dois andares e foco em música negra e beats atuais." },
  { city: "Salvador", category: "Balada", name: "Amsterdam Salvador", description: "Focada no público LGBTQIA+ com festas de pop e eletrônico na Pirâmide do Rio Vermelho." },
  { city: "Salvador", category: "Balada", name: "Pura Vida Hostel", description: "Eventos de música eletrônica e reggae em um casarão histórico no Santa Teresa/Barra." },
  # Festas Típicas/Ensaios
  { city: "Salvador", category: "Festa", name: "Terça da Benção (Olodum)", description: "O lendário ensaio do Olodum nas ruas do Pelourinho todas as terças-feiras." },
  { city: "Salvador", category: "Festa", name: "Ensaio do Cortejo Afro", description: "Acontece nas segundas-feiras de verão no Pelourinho, misturando percussão e estética pop." },
  { city: "Salvador", category: "Festa", name: "Noite de Iemanjá (02/02)", description: "A maior festa de rua de Salvador fora o Carnaval, concentrada no Rio Vermelho." },
  { city: "Salvador", category: "Festa", name: "Ensaio da Timbalada", description: "O famoso 'Candyall Guetho Square', uma explosão de percussão no bairro do Candeal." },
  { city: "Salvador", category: "Festa", name: "Lavagem do Bonfim", description: "Segunda maior festa popular da Bahia, uma caminhada de 8km com muita fé e festa." },

  # --- SÃO PAULO ---
  # Restaurantes
  { city: "São Paulo", category: "Restaurante", name: "A Casa do Porco", description: "Alta gastronomia democrática focada em porco caipira; eleito entre os melhores do mundo." },
  { city: "São Paulo", category: "Restaurante", name: "Mocotó", description: "Cozinha sertaneja premiada na Vila Medeiros; autêntico e sem frescuras." },
  { city: "São Paulo", category: "Restaurante", name: "Jiquitaia", description: "Cozinha brasileira autoral de excelência no Baixo Augusta." },
  { city: "São Paulo", category: "Restaurante", name: "Cora", description: "No topo de um prédio no Centro, focado em ingredientes sazonais e fogo de chão." },
  { city: "São Paulo", category: "Restaurante", name: "Tan Tan", description: "Misto de lámen bar e coquetelaria premiada mundialmente em Pinheiros." },
  # Bares
  { city: "São Paulo", category: "Bar", name: "Bar dos Arcos", description: "Localizado no subsolo do Teatro Municipal, entre as arcadas de pedra originais." },
  { city: "São Paulo", category: "Bar", name: "Guarita Bar", description: "Focado em coquetelaria impecável e petiscos de chef em Pinheiros." },
  { city: "São Paulo", category: "Bar", name: "Fel", description: "Bar minimalista no Edifício Copan focado em coquetéis clássicos esquecidos." },
  { city: "São Paulo", category: "Bar", name: "Kinu", description: "Izakaya (boteco japonês) autêntico na Liberdade, frequentado pela comunidade local." },
  { city: "São Paulo", category: "Bar", name: "Riviera Bar", description: "Bar histórico na esquina da Paulista com Consolação, ícone da boêmia paulistana." },
  # Baladas
  { city: "São Paulo", category: "Balada", name: "D-Edge", description: "Referência mundial em techno com design futurista iluminado na Barra Funda." },
  { city: "São Paulo", category: "Balada", name: "Mamba Negra", description: "Festa itinerante underground focada em música eletrônica e performances artísticas." },
  { city: "São Paulo", category: "Balada", name: "Mundo Pensante", description: "Bixiga; mistura de shows ao vivo, brasilidades e ritmos latinos." },
  { city: "São Paulo", category: "Balada", name: "Tokyo", description: "Prédio no centro com karaokê, restaurante e pista de dança no rooftop." },
  { city: "São Paulo", category: "Balada", name: "Heavy Love", description: "Vibe de house music em Pinheiros com um terraço e público descolado." },
  # Festas
  { city: "São Paulo", category: "Festa", name: "Virada Cultural", description: "24h de shows gratuitos espalhados por toda a cidade em maio." },
  { city: "São Paulo", category: "Festa", name: "Festival de Interlagos", description: "Grande evento de música e cultura que ocupa o autódromo anualmente." },
  { city: "São Paulo", category: "Festa", name: "Bloco Acadêmicos do Baixo Augusta", description: "O maior bloco de pré-carnaval de SP, arrastando multidões pela Consolação." },
  { city: "São Paulo", category: "Festa", name: "Festa de San Gennaro", description: "Tradicional festa de rua italiana no bairro da Mooca em setembro." },
  { city: "São Paulo", category: "Festa", name: "Carnaval de Rua de SP", description: "Considerado um dos maiores do Brasil, com centenas de blocos independentes." },

  # --- RIO DE JANEIRO ---
  # Restaurantes
  { city: "Rio de Janeiro", category: "Restaurante", name: "Aprazível", description: "Cozinha brasileira criativa em Santa Teresa com mesas em gazebos e vista total." },
  { city: "Rio de Janeiro", category: "Restaurante", name: "Sud, o Pássaro Verde", description: "O 'bistrô de garagem' da chef Roberta Sudbrack; comida feita no fogo no Jardim Botânico." },
  { city: "Rio de Janeiro", category: "Restaurante", name: "Oteque", description: "Cozinha autoral focada em ingredientes marinhos em Botafogo; minimalista e potente." },
  { city: "Rio de Janeiro", category: "Restaurante", name: "Amir", description: "O restaurante árabe mais respeitado de Copacabana; fuja dos roteiros turísticos." },
  { city: "Rio de Janeiro", category: "Restaurante", name: "Gruta do Fado", description: "Cozinha portuguesa autêntica no Leme, ambiente acolhedor e familiar." },
  # Bares
  { city: "Rio de Janeiro", category: "Bar", name: "Bar do Omar", description: "Samba, cerveja e resistência com vista para a zona portuária no Morro do Pinto." },
  { city: "Rio de Janeiro", category: "Bar", name: "Pavão Azul", description: "Copacabana; famoso pelas pataniscas de bacalhau e clima de boteco raiz." },
  { city: "Rio de Janeiro", category: "Bar", name: "Galeto Sat's", description: "O clássico fim de noite carioca em Copacabana ou Botafogo; galeto na brasa e cachaças." },
  { city: "Rio de Janeiro", category: "Bar", name: "Banda de Ipanema", description: "Bar icônico que é ponto de encontro pré e pós praia em Ipanema." },
  { city: "Rio de Janeiro", category: "Bar", name: "Bafo da Prainha", description: "No Largo da Prainha, mesas na rua, carnes defumadas e muito samba." },
  # Baladas
  { city: "Rio de Janeiro", category: "Balada", name: "Circo Voador", description: "Lapa; o palco mais importante da música brasileira independente e festas icônicas." },
  { city: "Rio de Janeiro", category: "Balada", name: "BCM (Baile do Cais do Porto)", description: "Festa de funk e ritmos urbanos com visual industrial na zona portuária." },
  { city: "Rio de Janeiro", category: "Balada", name: "Fosfobox", description: "Copacabana; reduto de música eletrônica, pop underground e rock." },
  { city: "Rio de Janeiro", category: "Balada", name: "Bofetada Club", description: "Ipanema; foco no público LGBTQIA+ com festas pop e ambiente descontraído." },
  { city: "Rio de Janeiro", category: "Balada", name: "New Mariuzinn", description: "Copacabana; mistura de ritmos brasileiros e eletrônico, frequentado por locais." },
  # Festas
  { city: "Rio de Janeiro", category: "Festa", name: "Pedra do Sal", description: "Rodas de samba históricas ao ar livre na Saúde todas as segundas e sextas." },
  { city: "Rio de Janeiro", category: "Festa", name: "Samba do Trabalhador", description: "Roda de samba tradicional de segunda-feira no Clube Renascença (Andaraí)." },
  { city: "Rio de Janeiro", category: "Festa", name: "Baile Charme de Madureira", description: "Abaixo do viaduto de Madureira, o maior baile de black music e charme do país." },
  { city: "Rio de Janeiro", category: "Festa", name: "Ensaio Técnico na Sapucaí", description: "Treinos das escolas de samba abertos ao público nos fins de semana pré-carnaval." },
  { city: "Rio de Janeiro", category: "Festa", name: "Réveillon de Copacabana", description: "A maior queima de fogos do mundo e shows gratuitos na areia." },

  # --- BELO HORIZONTE ---
  # Restaurantes
  { city: "Belo Horizonte", category: "Restaurante", name: "Xapuri", description: "Referência em comida mineira clássica com fogão a lenha na Pampulha." },
  { city: "Belo Horizonte", category: "Restaurante", name: "Cozinha Tupis", description: "Cozinha de balcão no Mercado Central com releituras modernas de clássicos mineiros." },
  { city: "Belo Horizonte", category: "Restaurante", name: "Glouton", description: "Lourdes; técnica francesa aplicada a ingredientes mineiros pelo chef Leo Paixão." },
  { city: "Belo Horizonte", category: "Restaurante", name: "Florestal", description: "Bairro Floresta; focado em vegetais e ingredientes do Cerrado, muito inovador." },
  { city: "Belo Horizonte", category: "Restaurante", name: "Nicolau Bar da Esquina", description: "Comida de boteco elevada a outro nível em um ambiente descontraído." },
  # Bares
  { city: "Belo Horizonte", category: "Bar", name: "Juramento 202", description: "Bar de esquina no bairro Pompeia; cerveja artesanal local e clima de rua total." },
  { city: "Belo Horizonte", category: "Bar", name: "Cofre Bar", description: "Instalado dentro de um antigo cofre de banco no centro de BH." },
  { city: "Belo Horizonte", category: "Bar", name: "Mercado Novo", description: "Ocupação moderna de um mercado antigo com dezenas de bares e petiscos autorais." },
  { city: "Belo Horizonte", category: "Bar", name: "Bar do Careca", description: "Cachoeirinha; o clássico dos clássicos para comer o fígado com jiló." },
  { city: "Belo Horizonte", category: "Bar", name: "Dubbel", description: "Savassi; focado em cervejas belgas e artesanais de alta qualidade." },
  # Baladas
  { city: "Belo Horizonte", category: "Balada", name: "Deputamadre Club", description: "Prado; a casa de techno mais tradicional e respeitada de Belo Horizonte." },
  { city: "Belo Horizonte", category: "Balada", name: "A Fábrica", description: "Distrito Industrial; espaço para grandes festas de eletrônico e festivais." },
  { city: "Belo Horizonte", category: "Balada", name: "Jack Rock Bar", description: "Savassi; reduto do rock n' roll clássico com bandas ao vivo." },
  { city: "Belo Horizonte", category: "Balada", name: "Gis Club", description: "Centro; foco no público LGBTQIA+ com festas pop e eletrônico." },
  { city: "Belo Horizonte", category: "Balada", name: "A Autêntica", description: "Santa Efigênia; palco para shows de música independente e festas alternativas." },
  # Festas
  { city: "Belo Horizonte", category: "Festa", name: "Carnaval de Rua de BH", description: "O crescimento mais rápido do país, com blocos politizados e criativos." },
  { city: "Belo Horizonte", category: "Festa", name: "Arraial de Belo Horizonte", description: "Um dos maiores festivais juninos do Brasil com concursos de quadrilha." },
  { city: "Belo Horizonte", category: "Festa", name: "Comida di Buteco", description: "O festival nasceu aqui; a cidade inteira vira um grande circuito de petiscos." },
  { city: "Belo Horizonte", category: "Festa", name: "Noturno nos Museus", description: "Evento onde os museus da cidade ficam abertos até a madrugada com programação especial." },
  { city: "Belo Horizonte", category: "Festa", name: "Festival Transborda", description: "Festival focado em música independente e novas tendências que ocupa a cidade." },

  # --- FORTALEZA ---
  # Restaurantes
  { city: "Fortaleza", category: "Restaurante", name: "Mar de Meninas", description: "Praia do Futuro; gastronomia cearense autoral com pé na areia e charme." },
  { city: "Fortaleza", category: "Restaurante", name: "Culinária da Van", description: "Benfica; comida regional raiz premiada em ambiente boêmio e artístico." },
  { city: "Fortaleza", category: "Restaurante", name: "O Banquete", description: "Meireles; experiência gastronômica inspirada em literatura e cinema." },
  { city: "Fortaleza", category: "Restaurante", name: "Zói Restaurante", description: "Culinária grega e mediterrânea com vista para a Lagoa do Colosso." },
  { city: "Fortaleza", category: "Restaurante", name: "Pulinho", description: "Cozinha de mercado moderna focada em pequenos produtores locais." },
  # Bares
  { city: "Fortaleza", category: "Bar", name: "Mambembe", description: "Praia de Iracema; centro cultural e bar, ponto de encontro da cena alternativa." },
  { city: "Fortaleza", category: "Bar", name: "Boteco do Arlindo", description: "Benfica; o clássico para chorinho, samba e cerveja de garrafa." },
  { city: "Fortaleza", category: "Bar", name: "Giz Cozinha Boêmia", description: "Meireles; bar elegante com música brasileira ao vivo e excelentes petiscos." },
  { city: "Fortaleza", category: "Bar", name: "Toca do Plácido", description: "Reduto raiz para ouvir jazz e música brasileira de qualidade." },
  { city: "Fortaleza", category: "Bar", name: "Paraíba Bar", description: "Benfica; famoso pelo 'espetinho' e pela aglomeração feliz na calçada." },
  # Baladas
  { city: "Fortaleza", category: "Balada", name: "Orbita Blue", description: "Praia do Futuro; vibe de beach club europeu com DJs e público jovem." },
  { city: "Fortaleza", category: "Balada", name: "Dragão do Mar (Haus)", description: "Festas eletrônicas e pop no entorno do centro cultural histórico." },
  { city: "Fortaleza", category: "Balada", name: "Living", description: "Aldeota; balada de luxo com foco em open format e música eletrônica." },
  { city: "Fortaleza", category: "Balada", name: "Level Club", description: "Praia de Iracema; foco no público LGBTQIA+ com muitas festas temáticas." },
  { city: "Fortaleza", category: "Balada", name: "Jamrock", description: "Praia de Iracema; foco em reggae, dub e ritmos jamaicanos à beira mar." },
  # Festas
  { city: "Fortaleza", category: "Festa", name: "Segunda-feira do Pirata", description: "A 'segunda mais louca do mundo' na Praia de Iracema, com muito forró e axé." },
  { city: "Fortaleza", category: "Festa", name: "Pré-Carnaval de Fortaleza", description: "Ocupa a Praia de Iracema e o Benfica com blocos tradicionais e modernos." },
  { city: "Fortaleza", category: "Festa", name: "São João de Fortaleza", description: "Grandes shows de forró no Aterro da Praia de Iracema em junho." },
  { city: "Fortaleza", category: "Festa", name: "Festival Maloca Dragão", description: "Grande festival de artes integradas que celebra o aniversário do centro cultural." },
  { city: "Fortaleza", category: "Festa", name: "Fortal", description: "A maior micareta fora de época do país, que acontece em julho." }
]

cities_data.each do |data|
  Recommendation.create!(data)
end

puts "Seed concluído! #{Recommendation.count} locais cadastrados para 5 cidades."
