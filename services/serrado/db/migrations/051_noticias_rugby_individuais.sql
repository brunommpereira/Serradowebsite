-- Rugby: um agradecimento para cada patrocinador (Proeonn, PUBL Outdoors, The Inventors), em vez da notícia conjunta.
-- A conjunta, se ainda estiver em rascunho, é arquivada. As novas ficam em rascunho, para publicar no backoffice.
update cms_news set status = 'archived', updated_at = now()
 where slug = 'obrigado-patrocinadores-do-rugby' and status = 'draft';

insert into cms_news (slug, title, category, summary, body, cover_url, author, status)
values
  (
    'rugby-obrigado-proeonn',
    'Rugby: obrigado, Proeonn',
    'Rugby',
    'A Proeonn é patrocinadora da secção de rugby do Serrado FC. Um agradecimento especial de toda a família do rugby.',
    $body$<p>O rugby do <strong>Serrado FC</strong> também se faz fora de campo, com quem acredita no nosso projeto. Hoje o obrigado vai para a <strong>Proeonn</strong>, patrocinadora da nossa secção de rugby.</p>
<img src="https://www.serradofc.pt/media/parceiros/proeonn.webp" alt="Logótipo Proeonn">
<h2>Porque este apoio é importante</h2>
<p>Com o apoio da Proeonn, os nossos atletas treinam e competem com melhores condições, e o rugby chega a mais crianças, jovens e adultos de Almada.</p>
<p>Obrigado, Proeonn, por fazerem parte da equipa! 🏉💙💛</p>$body$,
    'https://www.serradofc.pt/media/parceiros/proeonn.webp',
    'Comunicação Serrado FC',
    'draft'
  ),
  (
    'rugby-obrigado-publ-outdoors',
    'Rugby: obrigado, PUBL Outdoors',
    'Rugby',
    'A PUBL Outdoors é patrocinadora da secção de rugby do Serrado FC. Um agradecimento especial de toda a família do rugby.',
    $body$<p>Hoje o agradecimento do rugby do <strong>Serrado FC</strong> vai para a <strong>PUBL Outdoors</strong>, patrocinadora da nossa secção de rugby.</p>
<img src="https://www.serradofc.pt/media/parceiros/publ-outdoors.webp" alt="Logótipo PUBL Outdoors">
<h2>Porque este apoio é importante</h2>
<p>Cada apoio ajuda a equipar os atletas, a ir aos jogos e torneios e a abrir o rugby a mais gente da nossa terra.</p>
<h2>Contactos</h2>
<ul>
<li><strong>Telefone:</strong> 212 742 858</li>
<li><strong>Site:</strong> <a href="https://publioutdoors.pt/" rel="noopener noreferrer">publioutdoors.pt</a></li>
</ul>
<p>Obrigado, PUBL Outdoors, por apoiarem o nosso rugby! 🏉💙💛</p>$body$,
    'https://www.serradofc.pt/media/parceiros/publ-outdoors.webp',
    'Comunicação Serrado FC',
    'draft'
  ),
  (
    'rugby-obrigado-the-inventors',
    'Rugby: obrigado, The Inventors',
    'Rugby',
    'A The Inventors, empresa da Caparica, é patrocinadora da secção de rugby do Serrado FC. Um agradecimento especial de toda a família do rugby.',
    $body$<p>O rugby do <strong>Serrado FC</strong> agradece à <strong>The Inventors</strong>, patrocinadora da nossa secção de rugby.</p>
<img src="https://www.serradofc.pt/media/parceiros/the-inventors.webp" alt="Logótipo The Inventors">
<h2>Quem é a The Inventors</h2>
<p>Uma empresa da <strong>Caparica</strong> que, desde 2016, cria experiências educativas de <strong>engenharia, arte e criatividade</strong> para escolas, campos de férias e ateliers. Saber mais em <a href="https://theinventors.io/" rel="noopener noreferrer">theinventors.io</a>.</p>
<h2>Porque este apoio é importante</h2>
<p>Com o apoio de empresas da nossa terra, o rugby do Serrado FC continua a crescer e a chegar a mais crianças, jovens e adultos.</p>
<p>Obrigado, The Inventors! 🏉💙💛</p>$body$,
    'https://www.serradofc.pt/media/parceiros/the-inventors.webp',
    'Comunicação Serrado FC',
    'draft'
  )
on conflict (slug) do nothing;
