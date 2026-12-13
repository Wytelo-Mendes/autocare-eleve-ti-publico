# AutoCare — ELEVE TI

Aplicativo web instalável para manter os dados do veículo, manutenções, despesas e documentos em um só lugar. Interface responsiva para celular e computador, com identidade visual ELEVE TI.

## Áreas

- **Início:** hodômetro, situação das manutenções, próximos prazos, primeiros passos e resumo do reparo do motor.
- **Manutenções:** catálogo organizado por sistemas do veículo, alertas por km/data, registro de serviços e intervalos configuráveis.
- **Gastos:** combustível, peças, serviços, seguro, IPVA/licenciamento e outras despesas, com resumos mensais/anuais, gráficos, custo por km e consumo aproximado.
- **Copiloto:** respostas locais baseadas nos dados cadastrados. Não é um modelo de IA nem substitui o manual ou um mecânico.
- **Histórico:** serviços, peças, oficinas, anexos e relatório imprimível para salvar como PDF.

O plano inicial acompanha como referência o manual Chevrolet Classic 2013. As condições de uso e a versão/motor devem ser confirmadas no [manual oficial](https://meu.chevrolet.com.br/content/dam/gmownercenter/gmsa/gmbr/dynamic/manuals/2013/chevrolet/Classic/pt/om_ng-chevrolet_Classic_my13-pt_BR.pdf); prazos não especificados são configuráveis e dependem de inspeção. O guia registra o intervalo geral de revisões, as diferenças para uso severo e os itens de manutenção programada.

## Executar

Abra esta pasta em um servidor HTTP local (por exemplo, `python -m http.server 8000`) e acesse `http://localhost:8000`. Service workers e instalação PWA precisam de `localhost` ou HTTPS.

## Supabase

O app usa autenticação por e-mail e senha e sincroniza os dados privados por usuário. Migrações em `supabase/migrations/` definem tabelas com Row Level Security. Chaves publicáveis ficam em `config.js`; não coloque uma chave secreta ou `service_role` no navegador.

Os alertas de prazo aparecem no painel quando o app está aberto. A permissão de notificações do navegador é preparada; notificações push confiáveis em segundo plano ainda requerem um serviço de push.

## Logo

`assets/eleve-ti-logo.svg` usa as cores do logo fornecido.
