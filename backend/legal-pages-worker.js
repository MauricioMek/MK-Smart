const LAST_UPDATED = '9 de dezembro de 2026';
const EMAIL = 'mauriciomessage@gmail.com';
const css = '*,*::before,*::after{box-sizing:border-box}html{background:#f4f1e9;color:#202a2b;font-family:Inter,ui-sans-serif,system-ui,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;line-height:1.65}body{margin:0}.top{background:#1f2b2c;color:#fbfaf5;padding:28px 24px 64px}.wrap{width:min(960px,100%);margin:0 auto}.brand{font-size:14px;font-weight:800;letter-spacing:.08em;text-transform:uppercase;color:#d5df7a}.top p{margin:10px 0 0;color:#dfe5de}.main{width:min(960px,calc(100% - 36px));margin:-38px auto 56px}.paper{background:#fffefa;border:1px solid #deddd4;border-radius:18px;padding:clamp(24px,5vw,52px);box-shadow:0 18px 45px rgba(31,43,44,.10)}h1{font-size:clamp(30px,5vw,42px);line-height:1.15;letter-spacing:-.035em;margin:0 0 12px}h2{font-size:20px;line-height:1.3;margin:32px 0 10px;color:#243334}p{margin:12px 0}ul,ol{padding-left:24px}li{margin:8px 0}.updated{color:#687171;font-size:14px;margin-bottom:26px}.notice{background:#f5f4ec;border-left:4px solid #bd674f;padding:14px 18px;border-radius:8px;margin:20px 0}.links{display:flex;flex-wrap:wrap;gap:12px;margin-top:34px;padding-top:22px;border-top:1px solid #e3e1d7}.links a{color:#315d5a;font-weight:700;text-decoration:none}.links a:hover{text-decoration:underline}.foot{padding:0 12px 40px;text-align:center;color:#687171;font-size:14px}a{color:#28655e}a:focus-visible{outline:3px solid #bd674f;outline-offset:3px;border-radius:3px}@media(max-width:600px){.top{padding:22px 18px 58px}.main{width:calc(100% - 24px)}.paper{border-radius:14px;padding:24px 20px}.links{display:grid;gap:10px}}';
const policies = {
  '/privacidade': {
    title: 'Política de Privacidade',
    description: 'Como o MK Smart Saúde trata dados pessoais no sistema de gestão para clínicas.',
    body: '<p class="updated">Última atualização: ' + LAST_UPDATED + '</p>' +
      '<p>Esta Política descreve o tratamento de dados pessoais no MK Smart Saúde, software de gestão para clínicas. Ela se aplica aos dados de cadastro e uso da plataforma e aos dados inseridos por clínicas clientes, conforme os módulos contratados e utilizados.</p>' +
      '<h2>Responsável e papéis no tratamento</h2>' +
      '<p>O serviço é operado por <strong>Mauricio Message Krowczuk, pessoa física</strong>. Contato de privacidade: <a href="mailto:' + EMAIL + '">' + EMAIL + '</a>.</p>' +
      '<p>Para dados de conta e segurança da própria plataforma, Mauricio poderá atuar como controlador. Para dados de pacientes e registros clínicos inseridos pela clínica, a clínica cliente define as finalidades e instruções e atua como controladora; o MK Smart Saúde os processa para fornecer o sistema, como operador. A clínica deve informar seus pacientes e definir a hipótese legal aplicável a cada finalidade.</p>' +
      '<h2>Dados tratados e finalidades</h2>' +
      '<p>Conforme os recursos utilizados, a plataforma pode tratar dados de conta e equipe (nome, e-mail, função e registros de acesso); dados de pacientes (identificação e contato); agenda e informações de atendimento; prontuários, documentos e informações de saúde inseridos pela clínica; e dados técnicos necessários à segurança, suporte e auditoria.</p>' +
      '<p>Esses dados são usados para autenticar usuários, organizar a rotina clínica, permitir o uso dos módulos contratados, manter a segurança, prestar suporte e cumprir obrigações legais. Informações de saúde são dados pessoais sensíveis e devem ser inseridas e acessadas somente por pessoas autorizadas e para finalidades legítimas da clínica.</p>' +
      '<h2>Infraestrutura e compartilhamento</h2>' +
      '<p>O MK Smart Saúde utiliza serviços da Cloudflare para hospedagem, execução da aplicação, banco de dados, armazenamento de arquivos e, quando habilitado, processamento de recursos de inteligência artificial. A Cloudflare pode processar dados em localidades onde seus serviços operam, inclusive fora do Brasil, conforme a configuração e os serviços utilizados.</p>' +
      '<p>Os dados não são vendidos. O acesso por fornecedores de infraestrutura fica limitado ao necessário para operar e proteger a plataforma.</p>' +
      '<div class="notice"><strong>Integrações de mensagens:</strong> as integrações oficiais de WhatsApp e Instagram ainda não estão habilitadas para uso geral em produção. Se um canal for habilitado para uma clínica, mensagens poderão ser processadas pela Meta e esta Política será atualizada com os detalhes aplicáveis antes do uso.</div>' +
      '<h2>Inteligência artificial</h2>' +
      '<p>Recursos de inteligência artificial são opcionais e podem processar apenas as informações necessárias para a função ativada pela clínica. O agente serve para apoio operacional e relacionamento; não realiza diagnóstico, prescrição nem substitui a avaliação de profissional de saúde. A equipe deve revisar respostas e assumir o atendimento quando houver dúvida clínica, urgência ou necessidade de julgamento profissional.</p>' +
      '<h2>Segurança e retenção</h2>' +
      '<p>São adotados controles como acesso por perfil, separação de dados por clínica, criptografia de campos configurados e registros de auditoria. Nenhuma medida elimina todos os riscos de segurança.</p>' +
      '<p>Os dados da clínica são mantidos enquanto o serviço estiver contratado e até a clínica solicitar a exclusão ou encerrar o contrato, observadas obrigações legais e necessidades legítimas de segurança. Cópias de segurança podem permanecer pelo período técnico necessário à recuperação ou pelo prazo exigido por lei; depois disso, são eliminadas conforme os ciclos operacionais aplicáveis. Dados de conta e registros necessários para segurança, cobrança ou cumprimento legal poderão ser mantidos pelo prazo correspondente.</p>' +
      '<h2>Direitos e solicitações</h2>' +
      '<p>Para acesso, correção ou exclusão de dados do prontuário e do atendimento, o paciente deve procurar a clínica responsável. Para dados da conta na plataforma ou questões de privacidade, escreva para <a href="mailto:' + EMAIL + '">' + EMAIL + '</a>. Poderemos confirmar a identidade e o vínculo com a clínica antes de atender o pedido. Não envie prontuários nem detalhes clínicos por e-mail.</p>' +
      '<p>A clínica poderá solicitar a exportação e exclusão dos dados sob sua responsabilidade. A exclusão pode ser limitada quando houver obrigação legal de guarda, necessidade de segurança ou cópias de segurança ainda dentro do ciclo de retenção.</p>' +
      '<h2>Atualizações e contato</h2>' +
      '<p>Esta Política poderá ser atualizada quando o serviço ou seus fornecedores mudarem. A versão vigente permanecerá disponível nesta página. Contato: <a href="mailto:' + EMAIL + '">' + EMAIL + '</a>.</p>'
  },
  '/termos': {
    title: 'Termos de Uso',
    description: 'Condições de uso do MK Smart Saúde para clínicas e seus usuários.',
    body: '<p class="updated">Última atualização: ' + LAST_UPDATED + '</p>' +
      '<p>Estes Termos regulam o uso do MK Smart Saúde, software de gestão para clínicas operado por <strong>Mauricio Message Krowczuk, pessoa física</strong>. Dúvidas sobre o serviço: <a href="mailto:' + EMAIL + '">' + EMAIL + '</a>.</p>' +
      '<h2>Contas e acesso</h2>' +
      '<p>A clínica deve indicar um responsável, manter os dados da conta atualizados, criar perfis de acordo com as funções da equipe e conceder somente os acessos necessários. Cada usuário deve proteger suas credenciais e comunicar suspeitas de acesso indevido. É proibido acessar dados de outra clínica ou compartilhar credenciais.</p>' +
      '<h2>Responsabilidades da clínica</h2>' +
      '<p>A clínica é responsável pelos dados que insere, pelas permissões concedidas, pelas instruções enviadas ao operador da plataforma e pelas informações e avisos fornecidos a pacientes e equipe. Também deve definir a base legal para o tratamento de dados pessoais e sensíveis, manter atendimento humano e cumprir as normas profissionais e de saúde aplicáveis.</p>' +
      '<h2>Uso clínico e inteligência artificial</h2>' +
      '<p>O MK Smart Saúde é uma ferramenta administrativa e de organização. Não presta atendimento médico, não diagnostica, não prescreve e não substitui o julgamento de profissional habilitado. Recursos de inteligência artificial, quando habilitados, fornecem apoio operacional e suas respostas devem ser conferidas pela equipe. Não use o sistema para emergências; procure o serviço de saúde adequado.</p>' +
      '<h2>Uso permitido e segurança</h2>' +
      '<p>O usuário deve usar a plataforma conforme seu perfil e a finalidade contratada. É proibido contornar controles de segurança, acessar informações sem autorização, inserir conteúdo ilícito ou enviar mensagens automatizadas sem as autorizações e regras aplicáveis ao canal.</p>' +
      '<h2>Planos, disponibilidade e suporte</h2>' +
      '<p>Recursos contratados, limites, preços, cobrança, suporte, exportação de dados e cancelamento serão definidos na proposta ou contrato aplicável à clínica. Não há preço ou nível de serviço fixado por estes Termos. A disponibilidade pode sofrer interrupções para manutenção, falhas de fornecedores ou eventos fora do controle do operador.</p>' +
      '<h2>Encerramento e dados</h2>' +
      '<p>O acesso pode ser suspenso diante de uso indevido, risco de segurança ou descumprimento contratual. No encerramento, a clínica pode solicitar exportação e exclusão de seus dados pelo contato informado, observadas obrigações legais e os ciclos técnicos de cópia de segurança.</p>' +
      '<h2>Atualizações</h2>' +
      '<p>Estes Termos podem ser atualizados para refletir mudanças no serviço. O uso continuado após a publicação de uma atualização constitui ciência da versão vigente, sem afastar a necessidade de formalizar alterações comerciais relevantes em contrato.</p>' +
      '<p>Contato: <a href="mailto:' + EMAIL + '">' + EMAIL + '</a>.</p>'
  },
  '/exclusao-de-dados': {
    title: 'Solicitação de exclusão de dados',
    description: 'Como solicitar acesso, exportação ou exclusão de dados do MK Smart Saúde.',
    body: '<p class="updated">Última atualização: ' + LAST_UPDATED + '</p>' +
      '<p>Esta página explica como solicitar a exclusão de dados relacionados ao MK Smart Saúde.</p>' +
      '<h2>Dados de pacientes e atendimento</h2>' +
      '<p>O prontuário e os dados do atendimento são administrados pela clínica responsável. O paciente deve solicitar acesso, correção ou exclusão diretamente à clínica. A clínica, como controladora desses dados, pode solicitar ao MK Smart Saúde a exportação ou exclusão dos registros sob sua responsabilidade.</p>' +
      '<h2>Dados de conta da plataforma</h2>' +
      '<p>Para solicitar acesso, correção ou exclusão de uma conta de usuário, envie uma mensagem para <a href="mailto:' + EMAIL + '?subject=Solicita%C3%A7%C3%A3o%20de%20dados%20%E2%80%94%20MK%20Smart%20Sa%C3%BAde">' + EMAIL + '</a> com o assunto <strong>Solicitação de dados — MK Smart Saúde</strong>.</p>' +
      '<ol><li>Informe seu nome, e-mail de acesso e a clínica relacionada ao pedido.</li><li>Explique se deseja acesso, correção, exportação ou exclusão.</li><li>Não envie prontuários, documentos de identidade ou detalhes clínicos por e-mail.</li><li>A equipe poderá solicitar confirmação proporcional de identidade e autorização antes de atuar.</li></ol>' +
      '<h2>Análise e retenção</h2>' +
      '<p>Os pedidos são tratados manualmente. A equipe confirmará o recebimento e informará o andamento após analisar o escopo. A exclusão poderá ser limitada ou adiada quando houver obrigação legal de guarda, necessidade de segurança ou dados em cópias de segurança dentro do ciclo técnico de retenção. Se o pedido envolver dados clínicos, a clínica responsável poderá precisar autorizar a operação.</p>' +
      '<p>Este procedimento não exclui automaticamente dados quando o e-mail é enviado; a solicitação será verificada e tratada pela equipe.</p>' +
      '<p>Contato: <a href="mailto:' + EMAIL + '">' + EMAIL + '</a>.</p>'
  }
};
const nav = '<nav class="links" aria-label="Documentos do MK Smart Saúde"><a href="/privacidade">Privacidade</a><a href="/termos">Termos de Uso</a><a href="/exclusao-de-dados">Exclusão de dados</a></nav>';
function render(page) {
  return '<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="description" content="' + page.description + '"><title>' + page.title + ' | MK Smart Saúde</title><style>' + css + '</style></head><body><header class="top"><div class="wrap"><div class="brand">MK Smart Saúde</div><p>Gestão clínica com segurança, clareza e cuidado.</p></div></header><main class="main"><article class="paper"><h1>' + page.title + '</h1>' + page.body + nav + '</article></main><footer class="foot">MK Smart Saúde · ' + LAST_UPDATED + '</footer></body></html>';
}
export default {
  async fetch(request) {
    const url = new URL(request.url);
    const path = url.pathname.replace(/\/+$/, '') || '/';
    if (request.method !== 'GET' && request.method !== 'HEAD') return new Response('Método não permitido', { status: 405, headers: { 'Allow': 'GET, HEAD' } });
    const page = policies[path];
    if (!page) return new Response('Página não encontrada', { status: 404, headers: { 'Content-Type': 'text/plain; charset=utf-8' } });
    const headers = {
      'Content-Type': 'text/html; charset=utf-8',
      'Cache-Control': 'public, max-age=300',
      'X-Content-Type-Options': 'nosniff',
      'Referrer-Policy': 'strict-origin-when-cross-origin',
      'X-Frame-Options': 'DENY',
      'Permissions-Policy': 'camera=(), microphone=(), geolocation=()',
      'Content-Security-Policy': "default-src 'none'; style-src 'unsafe-inline'; base-uri 'none'; frame-ancestors 'none'; form-action 'none'"
    };
    return new Response(request.method === 'HEAD' ? null : render(page), { status: 200, headers });
  }
};