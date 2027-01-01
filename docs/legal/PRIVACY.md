# Política de Privacidade da CLI Anka

versão: 1.0 · vigência: a partir de 2027-01-01

## Summary in English

This policy covers the Anka CLI and its public installer, `anka-setup`. The full text below is in Brazilian Portuguese.

- **Who we are.** ANKA TECH SERVICOS EM INTELIGENCIA LTDA (Brazil) is the data controller. Contact: privacidade@ankatech.com.br.
- **Installer, before login.** It asks our server for public keys and tells it the operating system and architecture. Every request to our server is recorded in an access log: date, time, IP address, port, method, path and response code. The log is kept for 190 days.
- **Installer, at login.** You sign in on GitHub. We request no OAuth scope, so the token reaches public profile data only. Our server reads your GitHub id and login. It does not store the token.
- **Without a licence.** Login is refused and your GitHub id, login and machine are not stored in our database. Only the access log and a service log line that does not identify you (90 days) remain.
- **With a licence.** We store your GitHub id and login, a random machine number, operating system, architecture, version, session data and last use.
- **Usage telemetry.** For each work round and ticket: duration, checks passed and failed, estimated cost, token counts, model family, and CPU and memory totals. It is linked to a pseudonym. It is on by default, and nothing is sent until a notice has been shown in a terminal. To turn it off, set `ANKA_TELEMETRIA=off` or `telemetry = "off"` in `anka.toml`.
- **Organization content.** For customer organizations, the CLI automatically sends the glossary, its term graph, the systems catalog and a technology summary. Turning telemetry off does not stop this. Personal data that we detect in the glossary and in the catalog is masked, but masking can fail.
- **Where.** Data is stored on AWS in the United States (us-east-1). We must keep the access log by law, and its transfer relies on article 33, IX, of the Brazilian data protection law (LGPD), including for people without a licence. Google masks personal data in glossary text, in São Paulo, Brazil.
- **Not collected.** Source code, prompts, model provider credentials, e-mail address and real name are not fields of anything we collect.

## Resumo em português

- **Quem somos.** A Anka é a controladora. Contato: privacidade@ankatech.com.br.
- **Instalador, antes do login.** Ele pede chaves públicas ao nosso servidor e informa o sistema e a arquitetura da máquina. Todo pedido ao servidor gera um registro de acesso, com IP, guardado por 190 dias.
- **Instalador, no login.** Você entra pelo GitHub. Não pedimos nenhum escopo. Lemos seu id e seu login e não gravamos o token.
- **Sem licença.** O login é recusado, e seu id, seu login e sua máquina não são gravados no cadastro. Ficam só o registro de acesso e uma linha de log que não identifica você.
- **Com licença.** Guardamos id e login do GitHub, dados da máquina e da sessão e o último uso.
- **Telemetria.** Uso, custo e consumo da máquina por rodada de trabalho e por ticket, ligados a um pseudônimo. Vem ligada, só começa depois do aviso e pode ser desligada (seção 9).
- **Conteúdo da organização.** Glossário, grafo do glossário, catálogo de sistemas e resumo de tecnologias sobem automaticamente, mesmo com a telemetria desligada.
- **Onde.** Na AWS, nos Estados Unidos. O Google censura dado pessoal do glossário, em São Paulo.

## 1. Quem somos

A CLI é a ferramenta de orquestração que a Anka fornece a times de desenvolvimento de outras empresas. O dev entra com a conta do GitHub.

- **Controladora:** ANKA TECH SERVICOS EM INTELIGENCIA LTDA, CNPJ 51.180.911/0001-89 ("Anka"). A Anka é controladora dos dados de licença, de uso e de acesso, e também do dado pessoal que apareça no conteúdo enviado pelo cliente.
- **Contato:** a Anka é agente de tratamento de pequeno porte (Resolução CD/ANPD nº 2/2022) e, por isso, não indica encarregado. Para falar com a Anka sobre seus dados, use privacidade@ankatech.com.br.
- **Cliente:** a empresa que contrata a CLI e libera o acesso do dev.

## 2. Quais dados tratamos

### 2.1 Licença e sessão

| O que | Dados |
|---|---|
| Empresa cliente | nome, situação, limites e canal da licença, edição, se a telemetria está ligada, datas do cadastro, do contrato e do encerramento |
| Assento (a licença do dev) | id e login do GitHub, pseudônimo de uso, situação, quem o cadastrou, datas de inclusão, revogação e expiração e, só no fim do contrato, a marca de que a pessoa era dona de um workspace |
| Último uso | data e hora, versão da CLI e sistema operacional |
| Máquina | número aleatório da instalação, sistema, arquitetura, versão, primeiro e último uso, situação e expiração |
| Sessão | número da sessão, id do GitHub, máquina, hash da credencial de renovação, datas de criação, renovação, expiração e encerramento, e motivo do encerramento |
| Revogação, suspensão ou exclusão | o que foi atingido (o id do GitHub, quando é um assento), categoria do motivo, quem da Anka fez, data e expiração; o login do GitHub, só no fim do contrato |

### 2.2 Uso (telemetria)

São enviados um evento por wave (uma rodada de trabalho dos agentes) e um por ticket. Eles não têm campo de texto livre, e o dev aparece só por um pseudônimo.

| O que | Dados |
|---|---|
| Nos dois eventos | identificador, dia, tipo e versão do evento, versão da CLI, origem e papel, número aleatório da wave, empresa cliente, pseudônimo, duração, verificações aprovadas e reprovadas, custo estimado e como ele foi calculado |
| Só por wave | sistema, arquitetura e número de tickets |
| Máquina, por wave | uso de processador, carga, memória e memória de troca da máquina; processador e memória usados pela ferramenta; faixas de núcleos e de memória; quantidade, período e origem das medições |
| Só por ticket | família do modelo de IA, quantidade de tokens de entrada, de saída e de cache, data da tabela de preços e resultado do ticket |

A CLI instala um serviço que mede o consumo da máquina e só faz medições enquanto a ferramenta está em uso. As categorias de processo, como navegador ou editor, ficam na sua máquina; só os totais são enviados.

### 2.3 Registro de acesso e log do serviço

- **Registro de acesso.** A cada pedido ao serviço, inclusive antes do login, gravamos data, hora, endereço IP, porta, método, caminho pedido e código da resposta. O caminho pode trazer o sistema e a arquitetura da máquina ou, quando você libera uma máquina, o número aleatório dela.
- **Limite de pedidos.** O IP também é avaliado na hora do pedido, para limitar a quantidade por endereço.
- **Log do serviço.** Guarda rota, código da resposta, tempo, tipo de erro, número do pedido, identificador da empresa cliente e contagens da censura. Não guarda IP nem token. O id do GitHub só entra nele quando a pessoa é da equipe da própria Anka.

### 2.4 Conteúdo da organização

Quando a máquina está ligada a uma organização cliente, a CLI envia à Anka os quatro conteúdos abaixo. O envio é automático e sem prévia, quando o conteúdo mudou, em três momentos: `anka org sync`, `anka doctor` e renovação da sessão. O cliente não escolhe o que fica de fora nem apaga o que foi enviado. **O envio acontece mesmo com a telemetria desligada.**

| Conteúdo | O que vai |
|---|---|
| Glossário | o texto das notas de termo da organização |
| Grafo do glossário | as relações entre esses termos |
| Catálogo de sistemas | identificador, nome do sistema ou fornecedor, categoria e termos que ele usa |
| Resumo de tecnologias | linguagens, frameworks, bancos, gerenciadores de pacote, integração contínua, tipos de verificação, orquestrador, tracker, fluxo de branches, caminhos das regras personalizadas e contagens, com versões e identificadores aleatórios de workspace e de repositório |

- **Uso.** Só análise interna da Anka, com sigilo. O texto não é redistribuído. Um termo pode virar uma tarefa interna da Anka, e a Anka pode escrever uma definição própria, de fonte pública, de um termo que conheceu ali.
- **Censura de dado pessoal.** O trecho achado é trocado por um marcador `[redacted:<tipo>]`, em três pontos:
  1. na máquina do dev, antes do envio: CPF, CNPJ, telefone, e-mail e nome de pessoa, no glossário e no nome e na categoria do catálogo;
  2. no servidor, antes de gravar: o texto do glossário passa por um detector do Google, que procura CPF, telefone, e-mail e nome de pessoa. Se o detector falhar, o envio é recusado e nada é gravado;
  3. depois de gravado, a pedido, inclusive nas versões antigas.
- **Limites.** A censura pode falhar. O grafo, o resumo e o catálogo não passam pelo detector do servidor. **Não ponha dado pessoal nem segredo no glossário.** A nota em que a CLI reconhece um segredo, ou dado pessoal no identificador, não é enviada.
- **Conferência.** `anka content show` mostra o que foi enviado e o que foi censurado ou ficou retido.

### 2.5 O que fica na sua máquina

Ficam na máquina as credenciais de sessão, o número da instalação, as chaves públicas do serviço, as marcas de aviso já mostrado, a fila e a cópia dos envios de uso, a cópia do conteúdo enviado, o registro do que foi censurado ou retido, as medições de consumo e a lista de sistemas candidatos ao catálogo. Os prazos estão na seção 10.

### 2.6 O que não coletamos

Credencial do provedor de modelo, prompt, código, nome de repositório, nome de ticket, e-mail e nome real do dev não são campos de nenhum envio. O conteúdo da seção 2.4 é texto do cliente e pode mencionar o que ele tiver escrito.

### 2.7 O instalador público `anka-setup`

Qualquer pessoa pode baixar o instalador, mas só quem tem licença conclui a instalação.

**Antes do login.** O instalador pede ao serviço as chaves públicas e informa o sistema e a arquitetura da máquina e, se configurado, o canal. Baixar o instalador do endereço da Anka e fazer esse pedido geram o registro de acesso da seção 2.3. O instalador também cria, na sua máquina, um número aleatório de instalação.

**No login.** Você autoriza o acesso numa página do GitHub, com um código. O instalador não pede nenhum escopo, então o token alcança só dado público do perfil. Ele envia ao serviço o token, o número da instalação, o sistema, a arquitetura, a versão e, se você informar, o cliente. O serviço confere o token no GitHub e lê seu id e seu login. O token não é gravado nem registrado em log.

**Se você não tem licença.** O login é recusado, e seu id, seu login, sua máquina e o token não são gravados no cadastro. Ficam só o registro de acesso, por 190 dias, e uma linha no log do serviço que não identifica você, por 90 dias, os dois nos Estados Unidos. Antes de recusar, o serviço pode perguntar ao GitHub se o seu login é da organização da própria Anka, para liberar a equipe dela. O instalador consulta seu login direto no GitHub, para mostrá-lo na mensagem de erro. Na sua máquina ficam as chaves públicas, o número da instalação e a pasta de sessão.

**Se você tem licença.** O serviço grava a máquina, a sessão e o último uso. O instalador mostra o aviso de transferência internacional (seção 6), baixa a CLI, a põe no PATH e roda `anka doctor --install`, que instala o serviço de medição de consumo.

## 3. Finalidades e bases legais

| Finalidade | Dados | Base legal (LGPD) |
|---|---|---|
| Controlar a licença | assento, último uso, máquina e sessão | legítimo interesse (art. 7º, IX) |
| Auditar revogação e exclusão | registro de revogação | exercício regular de direito em contrato (art. 7º, VI) |
| Medir adoção, custo e peso da ferramenta e melhorar o produto | eventos de uso e pseudônimo | legítimo interesse (art. 7º, IX); você pode se opor desligando a telemetria |
| Guardar o registro de acesso exigido em lei | registro de acesso | obrigação legal (art. 7º, II; Marco Civil da Internet, art. 15) |
| Limitar o número de pedidos por IP e investigar abuso | endereço IP | legítimo interesse (art. 7º, IX) |
| Operar o serviço e corrigir falhas | log do serviço | legítimo interesse (art. 7º, IX) |
| Analisar vocabulário e tecnologias para enriquecer a base da Anka | conteúdo da organização | execução do contrato com a empresa (art. 7º, V) |
| Registrar quem da equipe da Anka fez cada ato | identificação da pessoa da equipe | execução do contrato de trabalho (art. 7º, V) |

## 4. Dados sensíveis e menores de idade

A CLI não pede dado pessoal sensível. É uma ferramenta de trabalho e não se destina a menores de 18 anos.

## 5. Com quem compartilhamos

| Quem | Papel | Onde | Para quê | Dados |
|---|---|---|---|---|
| Amazon Web Services (AWS) | operadora | Estados Unidos (us-east-1) | hospedar todo o serviço | os das seções 2.1 a 2.4 e 2.7 |
| Google | suboperador | Brasil (São Paulo, southamerica-east1) | achar dado pessoal no glossário antes de gravar | texto das notas do glossário, sem identificador do cliente nem da nota |
| GitHub | terceiro | Estados Unidos e outros países onde ele opera | identificar o dev | login, id e o token enviado para validação |

O login é feito direto no GitHub, sob os termos dele. A ferramenta também usa as contas que você ou sua empresa configura, como GitHub, tracker e provedor de modelo de IA, sob os termos de cada um. Essas credenciais não passam pelo serviço da Anka, salvo o token do login descrito na seção 2.7.

O registro de acesso só é entregue a terceiros por ordem judicial.

## 6. Transferência internacional

Tudo o que o serviço guarda fica nos Estados Unidos (AWS, us-east-1): cadastro, sessões, uso, conteúdo da organização, registro de acesso e log. É uma transferência internacional (LGPD, art. 33). Para quem usa a CLI por uma empresa cliente, ela se apoia no consentimento da empresa, dado no contrato. A censura do glossário pelo Google é processada em São Paulo.

O registro de acesso é guardado por obrigação legal (Marco Civil da Internet, art. 15; LGPD, art. 7º, II), e a transferência dele se apoia no art. 33, IX, da LGPD. Isso vale também para quem baixa o instalador ou tenta o login sem ter licença. Dessa pessoa fica ainda, nos Estados Unidos, uma linha no log do serviço, que não a identifica.

Depois do primeiro login aceito em cada máquina, o `anka-setup` ou o `anka login` mostra o aviso abaixo, e o mostra de novo quando o texto muda:

> **Transferência internacional dos seus dados**
>
> O serviço da CLI da Anka roda na Amazon Web Services (AWS), na região us-east-1, nos Estados Unidos. Ficam lá: o id e o login da sua conta do GitHub, o pseudônimo do seu assento, o registro de cada acesso (data e hora, IP, porta, método, caminho e código da resposta), os dados da sua máquina e da sua sessão, o uso e o custo de cada wave e ticket, e o conteúdo da organização (glossário, grafo do glossário, catálogo de sistemas e resumo de stack).
>
> Finalidades: controlar a licença, guardar o registro de acesso exigido em lei, limitar abuso, melhorar o produto e analisar o vocabulário e a stack da organização.
>
> Quem trata por conta da Anka: a AWS, operadora de todo o serviço, e o Google, suboperador só da censura de dado pessoal no glossário, com processamento em São Paulo (southamerica-east1).
>
> A transferência se apoia no consentimento da empresa que contrata a CLI, dado no contrato; a do registro de acesso, na obrigação legal de guardá-lo (LGPD, art. 33, IX). O consentimento alcança você por meio do seu empregador, que se obriga a informar você.
>
> A Anka é a controladora dos dados de licença, de uso e de acesso, e também do dado pessoal que apareça no conteúdo da organização. Os prazos de guarda e os seus direitos estão na Política de Privacidade da CLI.

## 7. Por quanto tempo guardamos

Os prazos ligados ao contrato contam do fim dele; contrato suspenso não corre prazo. A remoção no fim do prazo é automática e pode atrasar alguns dias.

| Dado | Prazo |
|---|---|
| Assento, pseudônimo e último uso | 12 meses depois do fim do contrato, ou antes, a pedido |
| Máquina e sessão | 180 dias depois do último login ou renovação; sair da conta encerra a sessão, mas não adianta a remoção |
| Registro de revogação, suspensão ou exclusão, com o id do GitHub | 5 anos depois do fim do contrato |
| Dados da empresa cliente | sem prazo |
| Eventos de uso | sem prazo; a exclusão é feita pelo vínculo, como explicado abaixo |
| Registro de acesso | 190 dias, salvo pedido de preservação de autoridade, que vale pelo período do pedido |
| Log do serviço | 90 dias |
| Conteúdo da organização | sem prazo, com as versões; a censura a pedido reescreve as versões antigas |
| Marca do trecho censurado a pedido (um código que não revela o trecho) | 12 meses depois do fim do contrato |

**Exclusão pelo vínculo.** Seus eventos de uso são ligados a você só por um pseudônimo, guardado no seu assento. A pedido, apagamos esse vínculo ou o assento inteiro. O histórico continua guardado, sem o registro que o ligava a você, e o assento desvinculado não volta a ser medido. A empresa cliente pode pedir o mesmo para todos os assentos.

Limites que você deve conhecer:

- a própria exclusão fica registrada com seu id do GitHub, o motivo e a data, por 5 anos depois do fim do contrato;
- os registros de máquina e de sessão não saem junto com o assento: expiram nos 180 dias;
- a empresa cliente sabe quem trabalhou em cada dia e, com poucos assentos, pode reidentificar o histórico;
- cópias de recuperação do banco guardam o item apagado por até 35 dias.

## 8. Segurança

- A conexão é cifrada com TLS 1.2 ou mais recente, e há limite de pedidos por IP.
- O token do GitHub não é guardado. Da credencial de renovação, o serviço guarda só o hash.
- A licença é assinada digitalmente, e a assinatura do pacote é conferida antes da instalação.
- O serviço identifica o cliente pela credencial assinada, não pelo que o pedido declara.
- O registro de acesso e o conteúdo da organização ficam separados, cada um com chave de cifragem própria.
- O serviço descarta o segredo que reconhece antes de enviar o glossário ao detector do Google.

## 9. Seus direitos

Pela LGPD (art. 18), você pode:

1. confirmar que tratamos dado seu;
2. acessar os dados;
3. corrigir dado incompleto, inexato ou desatualizado;
4. pedir anonimização, bloqueio ou eliminação de dado desnecessário, excessivo ou tratado em desconformidade com a lei;
5. pedir a portabilidade;
6. pedir a eliminação do dado tratado com consentimento;
7. saber com quem compartilhamos;
8. saber o que acontece se não der consentimento;
9. revogar o consentimento.

Você também pode se opor a tratamento sem consentimento feito em desconformidade com a lei (art. 18, § 2º). Nenhuma finalidade usa o seu consentimento como base legal. O consentimento aparece só na transferência internacional, e quem o dá é a empresa, no contrato.

- **Como pedir.** Escreva para privacidade@ankatech.com.br. É gratuito, e respondemos em até 15 dias.
- **Conteúdo da organização.** Se você foi citado no glossário, pode pedir, direto ou pela empresa, a censura do trecho, inclusive nas versões antigas. O termo continua.
- **Registro de acesso.** É guardado por obrigação legal (Marco Civil da Internet, art. 15; LGPD, art. 16, I) e não é eliminado a pedido antes do prazo. Como o endereço IP não prova quem é a pessoa, informamos a quem pede só se existe registro para o IP e o horário indicados, e quantos; o conteúdo só sai por ordem judicial.
- **Reclamação.** Você também pode reclamar à ANPD e, como consumidor, aos órgãos de defesa do consumidor.

### Como desligar a telemetria

A telemetria vem ligada. Qualquer um destes a desliga:

1. **No workspace ou na organização:** `telemetry = "off"` em `.anka/anka.toml` do workspace, ou em `overlay/anka.toml` do repositório da organização.
2. **Na máquina:** a variável de ambiente `ANKA_TELEMETRIA=off`, ou a mesma linha em `~/.config/anka/maquina.env`.
3. **Na empresa inteira:** a pedido da empresa cliente, a Anka desliga no cadastro.

Nada de uso é enviado antes de a CLI mostrar, num terminal, o aviso da telemetria. Ele aparece no primeiro `anka usage show` ou `anka usage send`. O `anka usage show` também mostra o próximo envio e o último.

Desligar a telemetria **não** apaga o histórico, **não** desliga o registro de licença e **não** desliga o envio do conteúdo da organização. Para desligar o serviço que mede o consumo da máquina, use `anka consumo desligar`.

## 10. Cookies e armazenamento local

| Item | Para quê | Duração |
|---|---|---|
| Cookie de sessão da interface local (`anka ui`, em 127.0.0.1) | autenticar o seu navegador; é estritamente necessário | até fechar o navegador |
| Armazenamento do navegador na interface local | preferências de tela e rascunho das respostas | o rascunho sai ao enviar a resposta; o resto fica até você limpar os dados do navegador |
| Credenciais de sessão | login e uso sem internet | a licença local vale 7 dias; `anka logout` apaga as credenciais |
| Medições de consumo | medir o peso da ferramenta | 14 dias, por padrão |
| Demais arquivos da seção 2.5 | funcionamento e conferência do que foi enviado | até você apagar a pasta da CLI (`~/.anka` no macOS e no Linux, `%LOCALAPPDATA%\Anka` no Windows) |

O cookie e o armazenamento do navegador não são enviados à Anka. A CLI não usa rastreadores nem ferramentas de análise de terceiros.

## 11. Incidentes de segurança

Se houver incidente que possa causar risco ou dano relevante, a Anka comunica à ANPD, avisa o contato da empresa cliente, que repassa aos devs, e publica um aviso neste repositório, em até 3 dias úteis depois de saber que ele afetou dado pessoal. A comunicação à ANPD é complementada em até 20 dias úteis (Resolução CD/ANPD nº 15/2024). O aviso é feito por esses meios porque o serviço não guarda o e-mail dos devs.

## 12. Mudanças nesta política

Cada mudança sai em uma versão nova, neste repositório público, e o histórico guarda as versões anteriores. Mudança de finalidade, de prazo ou de compartilhamento é avisada no topo do texto.
