-- Perguntas da anamnese (gerado a partir de bin/import-google-form-anamnese.php).
-- Idempotente: so insere o que ainda nao existe.
SET NAMES utf8mb4;

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q01_base_matematica', 'No ensino médio, como você avalia sua base em Matemática?', 'intensidade_1_5', 0, 1, 1, '{"escala":["Muito fraca","2","3","4","Excelente"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q01_base_matematica');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q02_dificuldades_medio', 'Quais conteúdos do ensino médio você sente mais dificuldade hoje?', 'multipla_escolha', 1, 1, 2, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q02_dificuldades_medio');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'funcoes_1o_e_2o_grau_exponenciais_logaritmos', 'Funções (1º e 2º grau, exponenciais, logaritmos)', 1, 1 FROM questions WHERE question_key = 'anamnese_q02_dificuldades_medio';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'trigonometria', 'Trigonometria', 2, 1 FROM questions WHERE question_key = 'anamnese_q02_dificuldades_medio';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'geometria_analitica', 'Geometria analítica', 3, 1 FROM questions WHERE question_key = 'anamnese_q02_dificuldades_medio';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'progressoes_pa_pg', 'Progressões (PA/PG)', 4, 1 FROM questions WHERE question_key = 'anamnese_q02_dificuldades_medio';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polinomios', 'Polinômios', 5, 1 FROM questions WHERE question_key = 'anamnese_q02_dificuldades_medio';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'algebra', 'Álgebra', 6, 1 FROM questions WHERE question_key = 'anamnese_q02_dificuldades_medio';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'outro', 'Outro', 7, 1 FROM questions WHERE question_key = 'anamnese_q02_dificuldades_medio';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q03_contato_previo_calculo', 'Você já teve contato com Cálculo antes da faculdade (ex.: cursinho, livro, vídeos)?', 'intensidade_1_5', 0, 1, 3, '{"escala":["Não, não vi nada sobre o assunto","2","3","4","Sim, bastante"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q03_contato_previo_calculo');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q04_preocupacao_calculo', 'No início de uma disciplina de Cálculo, o que mais te preocupa?', 'multipla_escolha', 1, 1, 4, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q04_preocupacao_calculo');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'linguagem_e_simbolos_matematicos', 'Linguagem e símbolos matemáticos', 1, 1 FROM questions WHERE question_key = 'anamnese_q04_preocupacao_calculo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'volume_de_exercicios', 'Volume de exercícios', 2, 1 FROM questions WHERE question_key = 'anamnese_q04_preocupacao_calculo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'dificuldade_em_interpretar_problemas', 'Dificuldade em interpretar problemas', 3, 1 FROM questions WHERE question_key = 'anamnese_q04_preocupacao_calculo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'tempo_para_acompanhar_as_aulas', 'Tempo para acompanhar as aulas', 4, 1 FROM questions WHERE question_key = 'anamnese_q04_preocupacao_calculo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'outros_cite_na_proxima_pergunta', 'Outros (cite na próxima pergunta)', 5, 1 FROM questions WHERE question_key = 'anamnese_q04_preocupacao_calculo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'outro', 'Outro', 6, 1 FROM questions WHERE question_key = 'anamnese_q04_preocupacao_calculo';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q05_tipo_instituicao', 'Você fez o ensino médio, ou técnico em instituição pública ou privada?', 'multipla_escolha', 0, 1, 5, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q05_tipo_instituicao');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'publica', 'Pública', 1, 1 FROM questions WHERE question_key = 'anamnese_q05_tipo_instituicao';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'privada', 'Privada', 2, 1 FROM questions WHERE question_key = 'anamnese_q05_tipo_instituicao';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q06_curso_graduacao', 'Qual o seu curso (Graduação)?', 'dissertativa', 0, 1, 6, '{"input":"text","attributes":{"placeholder":"Digite o nome do seu curso","maxlength":150}}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q06_curso_graduacao');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q07_semestre', 'Qual o semestre está cursando?', 'multipla_escolha', 0, 1, 7, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q07_semestre');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, '1', '1', 1, 1 FROM questions WHERE question_key = 'anamnese_q07_semestre';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, '2', '2', 2, 1 FROM questions WHERE question_key = 'anamnese_q07_semestre';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, '3', '3', 3, 1 FROM questions WHERE question_key = 'anamnese_q07_semestre';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, '4', '4', 4, 1 FROM questions WHERE question_key = 'anamnese_q07_semestre';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, '5', '5', 5, 1 FROM questions WHERE question_key = 'anamnese_q07_semestre';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, '6', '6', 6, 1 FROM questions WHERE question_key = 'anamnese_q07_semestre';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, '7', '7', 7, 1 FROM questions WHERE question_key = 'anamnese_q07_semestre';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, '8', '8', 8, 1 FROM questions WHERE question_key = 'anamnese_q07_semestre';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, '9', '9', 9, 1 FROM questions WHERE question_key = 'anamnese_q07_semestre';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, '10', '10', 10, 1 FROM questions WHERE question_key = 'anamnese_q07_semestre';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q08_campus_polo', 'Qual o campus ou polo em que estuda?', 'multipla_escolha', 0, 1, 8, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'campus_braganca_paulista', 'Câmpus Bragança Paulista', 1, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'campus_campinas_cambui', 'Câmpus Campinas (Cambuí)', 2, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'campus_campinas_swift', 'Câmpus Campinas (Swift)', 3, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'campus_sagrado_coracao', 'Câmpus Sagrado Coração', 4, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'campus_itatiba', 'Câmpus Itatiba', 5, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_cambui', 'Polo Cambuí', 6, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_pouso_alegre', 'Polo Pouso Alegre', 7, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_extrema', 'Polo Extrema', 8, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_itajuba', 'Polo Itajubá', 9, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_petropolis', 'Polo Petrópolis', 10, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_campinas_cambui', 'Polo Campinas (Cambuí)', 11, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_campinas_swift', 'Polo Campinas (Swift)', 12, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_braganca_paulista', 'Polo Bragança Paulista', 13, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_sao_jose_dos_campos', 'Polo São José dos Campos', 14, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_sao_bernardo_do_campo', 'Polo São Bernardo do Campo', 15, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_paulinia', 'Polo Paulínia', 16, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_jundiai', 'Polo Jundiaí', 17, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_mairipora', 'Polo Mairiporã', 18, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_atibaia', 'Polo Atibaia', 19, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'polo_amparo', 'Polo Amparo', 20, 1 FROM questions WHERE question_key = 'anamnese_q08_campus_polo';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q09_horas_estudo', 'Em média, quantas horas por semana você consegue dedicar aos estudos fora do horário das aulas presenciais?', 'multipla_escolha', 0, 1, 9, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q09_horas_estudo');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'ate_2_horas', 'Até 2 horas', 1, 1 FROM questions WHERE question_key = 'anamnese_q09_horas_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'entre_2_horas_e_4_horas', 'Entre 2 horas e 4 horas', 2, 1 FROM questions WHERE question_key = 'anamnese_q09_horas_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'entre_4_horas_e_6_horas', 'Entre 4 horas e 6 horas', 3, 1 FROM questions WHERE question_key = 'anamnese_q09_horas_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'entre_6_horas_e_8_horas', 'Entre 6 horas e 8 horas', 4, 1 FROM questions WHERE question_key = 'anamnese_q09_horas_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'entre_8_horas_e_10_horas', 'Entre 8 horas e 10 horas', 5, 1 FROM questions WHERE question_key = 'anamnese_q09_horas_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'mais_de_10_horas', 'Mais de 10 horas', 6, 1 FROM questions WHERE question_key = 'anamnese_q09_horas_estudo';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q10_local_estudo', 'Qual o seu local preferencial de estudo?', 'multipla_escolha', 1, 1, 10, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q10_local_estudo');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'minha_casa', 'Minha casa', 1, 1 FROM questions WHERE question_key = 'anamnese_q10_local_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'casa_de_um_parente_ou_amigo_a', 'Casa de um parente ou amigo(a)', 2, 1 FROM questions WHERE question_key = 'anamnese_q10_local_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'biblioteca_da_universidade', 'Biblioteca da universidade', 3, 1 FROM questions WHERE question_key = 'anamnese_q10_local_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'biblioteca_publica', 'Biblioteca pública', 4, 1 FROM questions WHERE question_key = 'anamnese_q10_local_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'laboratorio', 'Laboratório', 5, 1 FROM questions WHERE question_key = 'anamnese_q10_local_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'outro', 'Outro', 6, 1 FROM questions WHERE question_key = 'anamnese_q10_local_estudo';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q11_autonomia_estudos', 'Em que medida você sente que consegue organizar e manter seus estudos sem precisar sempre da orientação do professor ou colegas?', 'intensidade_1_5', 0, 1, 11, '{"escala":["Nada autônomo - só consigo estudar quando há orientação direta","2","3","4","Muito autônomo - sou totalmente capaz de estudar e aprender sem depender de orientações externas"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q11_autonomia_estudos');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q12_estrategias_aprender', 'Quais estratégias você mais costuma usar para aprender?', 'multipla_escolha', 1, 1, 12, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q12_estrategias_aprender');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'resumos', 'Resumos', 1, 1 FROM questions WHERE question_key = 'anamnese_q12_estrategias_aprender';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'mapas_mentais', 'Mapas mentais', 2, 1 FROM questions WHERE question_key = 'anamnese_q12_estrategias_aprender';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'video_aulas', 'Vídeo aulas', 3, 1 FROM questions WHERE question_key = 'anamnese_q12_estrategias_aprender';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'exercicios_praticos_e_teoricos', 'Exercícios práticos e teóricos', 4, 1 FROM questions WHERE question_key = 'anamnese_q12_estrategias_aprender';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'outro', 'Outro', 5, 1 FROM questions WHERE question_key = 'anamnese_q12_estrategias_aprender';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q13_preferencia_conteudos', 'Preferência por conteúdos.', 'multipla_escolha', 0, 1, 13, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q13_preferencia_conteudos');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'textuais', 'Textuais', 1, 1 FROM questions WHERE question_key = 'anamnese_q13_preferencia_conteudos';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'visuais', 'Visuais', 2, 1 FROM questions WHERE question_key = 'anamnese_q13_preferencia_conteudos';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'auditivos', 'Auditivos', 3, 1 FROM questions WHERE question_key = 'anamnese_q13_preferencia_conteudos';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'interativos', 'Interativos', 4, 1 FROM questions WHERE question_key = 'anamnese_q13_preferencia_conteudos';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q14_experiencia_recursos', 'Experiência prévia com mapas mentais, resumos, simuladores, quizzes.', 'intensidade_1_5', 0, 1, 14, '{"escala":["Nenhuma experiência","2","3","4","Grande experiência"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q14_experiencia_recursos');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q15_motivacao', 'Motivação intrínseca (aprender por interesse) x extrínseca (nota, diploma).', 'intensidade_1_5', 0, 1, 15, '{"escala":["Motivação intrínseca muito menor que a extrínseca","2","3","4","Motivação intrínseca muito maior que a extrínseca"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q15_motivacao');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q16_areas_dificuldade', 'Principais áreas de dificuldade (ex.: cálculo, programação, interpretação de texto).', 'dissertativa', 0, 1, 16, '{"input":"textarea","attributes":{"placeholder":"Descreva as áreas em que você sente mais dificuldade","maxlength":500}}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q16_areas_dificuldade');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q17_ansiedade_provas', 'Como você se sente antes de provas e trabalhos?', 'intensidade_1_5', 0, 1, 17, '{"escala":["Tranquilo(a), sem ansiedade","2","3","4","Ansiedade extrema"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q17_ansiedade_provas');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q18_obstaculos_ead', 'Percepção sobre os maiores obstáculos no EaD (tempo, conteúdo, engajamento, apoio docente).', 'multipla_escolha', 0, 1, 18, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q18_obstaculos_ead');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'tempo_disponivel_para_estudar', 'Tempo disponível para estudar', 1, 1 FROM questions WHERE question_key = 'anamnese_q18_obstaculos_ead';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'os_conteudos_sao_complexos', 'Os conteúdos são complexos', 2, 1 FROM questions WHERE question_key = 'anamnese_q18_obstaculos_ead';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'nao_consigo_engajar_nas_aulas', 'Não consigo engajar nas aulas', 3, 1 FROM questions WHERE question_key = 'anamnese_q18_obstaculos_ead';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'nao_percebo_o_apoio_docente', 'Não percebo o apoio docente', 4, 1 FROM questions WHERE question_key = 'anamnese_q18_obstaculos_ead';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'o_apoio_docente_existe_mas_nao_e_o_adequado_para_mim', 'O apoio docente existe, mas não é o adequado para mim', 5, 1 FROM questions WHERE question_key = 'anamnese_q18_obstaculos_ead';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q19_familiaridade_ava', 'Nível de familiaridade com o Ambiente Virtual de Aprendizagem (AVA ou plataforma).', 'intensidade_1_5', 0, 1, 19, '{"escala":["Nenhuma familiaridade","2","3","4","Total familiaridade"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q19_familiaridade_ava');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q20_frequencia_acesso', 'Frequência de acesso.', 'multipla_escolha', 0, 1, 20, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q20_frequencia_acesso');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'diaria', 'Diária', 1, 1 FROM questions WHERE question_key = 'anamnese_q20_frequencia_acesso';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'semanal', 'Semanal', 2, 1 FROM questions WHERE question_key = 'anamnese_q20_frequencia_acesso';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'mensal', 'Mensal', 3, 1 FROM questions WHERE question_key = 'anamnese_q20_frequencia_acesso';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'eventual', 'Eventual', 4, 1 FROM questions WHERE question_key = 'anamnese_q20_frequencia_acesso';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'nenhuma', 'Nenhuma', 5, 1 FROM questions WHERE question_key = 'anamnese_q20_frequencia_acesso';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q21_dispositivo_estudo', 'Dispositivo mais usado por você para acessar aulas e estudar.', 'multipla_escolha', 1, 1, 21, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q21_dispositivo_estudo');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'computador_notebook_proprio', 'Computador / Notebook próprio', 1, 1 FROM questions WHERE question_key = 'anamnese_q21_dispositivo_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'computador_notebook_da_universidade', 'Computador / Notebook da universidade', 2, 1 FROM questions WHERE question_key = 'anamnese_q21_dispositivo_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'smartphone_celular', 'Smartphone (Celular)', 3, 1 FROM questions WHERE question_key = 'anamnese_q21_dispositivo_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'tablet', 'Tablet', 4, 1 FROM questions WHERE question_key = 'anamnese_q21_dispositivo_estudo';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'aparelho_de_televisao', 'Aparelho de televisão', 5, 1 FROM questions WHERE question_key = 'anamnese_q21_dispositivo_estudo';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q22_conforto_ia', 'Qual o seu nível de conforto com ferramentas de IA.', 'intensidade_1_5', 0, 1, 22, '{"escala":["Não tenho nenhuma prática com o uso das IAs","2","3","4","Uso todas as ferramentas que tenho à disposição"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q22_conforto_ia');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q23_dependencia_ia', 'Qual seu nível de dependência destas ferramentas? (chatbots, geradores de resumos, IA generativa)', 'intensidade_1_5', 0, 1, 23, '{"escala":["Não utilizo IA para nenhuma atividade","2","3","4","Preciso utilizar em todas as atividades que realizo, desde escrever uma mensagem até nas atividades e trabalhos acadêmicos"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q23_dependencia_ia');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q24_como_ajudar', 'De que forma você acha que o assistente pode te ajudar mais?', 'multipla_escolha', 1, 1, 24, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q24_como_ajudar');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'explicacoes_extras', 'Explicações extras', 1, 1 FROM questions WHERE question_key = 'anamnese_q24_como_ajudar';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'recomendacoes_de_materiais', 'Recomendações de materiais', 2, 1 FROM questions WHERE question_key = 'anamnese_q24_como_ajudar';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'gestao_de_tempo', 'Gestão de tempo', 3, 1 FROM questions WHERE question_key = 'anamnese_q24_como_ajudar';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'lembretes_de_prazos', 'Lembretes de prazos', 4, 1 FROM questions WHERE question_key = 'anamnese_q24_como_ajudar';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'roteiro_de_estudos', 'Roteiro de estudos', 5, 1 FROM questions WHERE question_key = 'anamnese_q24_como_ajudar';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q25_forma_retorno', 'Como você gostaria de receber o retorno do assistente?', 'multipla_escolha', 1, 1, 25, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q25_forma_retorno');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'relatorios_semanais', 'Relatórios semanais', 1, 1 FROM questions WHERE question_key = 'anamnese_q25_forma_retorno';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'alertas_rapidos', 'Alertas rápidos', 2, 1 FROM questions WHERE question_key = 'anamnese_q25_forma_retorno';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'dashboards_visuais', 'Dashboards visuais', 3, 1 FROM questions WHERE question_key = 'anamnese_q25_forma_retorno';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'trilha_de_estudos_dentro_da_materia', 'Trilha de estudos dentro da matéria', 4, 1 FROM questions WHERE question_key = 'anamnese_q25_forma_retorno';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'resumos', 'Resumos', 5, 1 FROM questions WHERE question_key = 'anamnese_q25_forma_retorno';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q26_abertura_testes', 'Grau de abertura para testes experimentais.', 'multipla_escolha', 0, 1, 26, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q26_abertura_testes');
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'usar_prototipos', 'Usar protótipos', 1, 1 FROM questions WHERE question_key = 'anamnese_q26_abertura_testes';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'responder_pesquisas_rapidas', 'Responder pesquisas rápidas', 2, 1 FROM questions WHERE question_key = 'anamnese_q26_abertura_testes';
INSERT IGNORE INTO question_options (question_id, option_value, option_label, option_order, active)
SELECT id, 'nao_quero_testes', 'Não quero testes', 3, 1 FROM questions WHERE question_key = 'anamnese_q26_abertura_testes';

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q27_autoavaliacao_desempenho', 'Autoavaliação de desempenho antes: Até o momento, como você avalia o seu desempenho em disciplinas EaD ou digitais já cursadas?', 'intensidade_1_5', 0, 0, 27, '{"escala":["Muito baixo","2","3","4","Excelente"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q27_autoavaliacao_desempenho');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q28_proficiencia_digital', 'Autoavaliação de proficiência digital.', 'intensidade_1_5', 0, 1, 28, '{"escala":["Iniciante","2","3","4","Avançado"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q28_proficiencia_digital');

INSERT INTO questions (question_key, enunciado, question_type, allows_multiple, is_required, question_order, config_json, active)
SELECT 'anamnese_q29_engajamento_atual', 'Engajamento atual.', 'intensidade_1_5', 0, 1, 29, '{"escala":["Engajamento nenhum","2","3","4","Engajamento forte"]}', 1
WHERE NOT EXISTS (SELECT 1 FROM questions WHERE question_key = 'anamnese_q29_engajamento_atual');
