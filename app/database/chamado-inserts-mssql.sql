SET IDENTITY_INSERT atendente ON; 

INSERT INTO atendente (id,system_user_id) VALUES (1,1); 

SET IDENTITY_INSERT atendente OFF; 

SET IDENTITY_INSERT categoria ON; 

INSERT INTO categoria (id,nome,email,descricao) VALUES (1,'Software','software@teste.com.br',''); 

INSERT INTO categoria (id,nome,email,descricao) VALUES (2,'Hardware','hardware@teste.com.br',''); 

INSERT INTO categoria (id,nome,email,descricao) VALUES (3,'Rede','rede@teste.com.br',''); 

SET IDENTITY_INSERT categoria OFF; 

SET IDENTITY_INSERT chamado ON; 

INSERT INTO chamado (id,solicitante_id,produto_id,categoria_id,status_id,prioridade_id,dt_abertura,observacao_abertura,atendente_id,tipo_problema_id,tipo_solucao_id,dt_fechamento,observacao_finalizacao,tempo_trabalho,recorente,mes_abertura,ano_abertura,anomes_abertura,ano_fechamento,mes_fechamento,anomes_fechamento) VALUES (1,1,1,1,6,1,'2022-07-01 10:00','Problemas teste',1,1,1,'2022-07-01 16:00','Resolvido!','01:00','F','07','2022','202207','07','2022',202207); 

SET IDENTITY_INSERT chamado OFF; 

SET IDENTITY_INSERT cliente ON; 

INSERT INTO cliente (id,segmento_id,system_user_id) VALUES (1,1,2); 

INSERT INTO cliente (id,segmento_id,system_user_id) VALUES (2,5,1); 

SET IDENTITY_INSERT cliente OFF; 

SET IDENTITY_INSERT cliente_produto ON; 

INSERT INTO cliente_produto (id,produto_id,cliente_id) VALUES (1,1,1); 

INSERT INTO cliente_produto (id,produto_id,cliente_id) VALUES (2,2,1); 

INSERT INTO cliente_produto (id,produto_id,cliente_id) VALUES (3,3,1); 

INSERT INTO cliente_produto (id,produto_id,cliente_id) VALUES (4,4,1); 

INSERT INTO cliente_produto (id,produto_id,cliente_id) VALUES (5,4,2); 

SET IDENTITY_INSERT cliente_produto OFF; 

SET IDENTITY_INSERT prioridade ON; 

INSERT INTO prioridade (id,nome,cor,ordem) VALUES (1,'Alta','#f44336',1); 

INSERT INTO prioridade (id,nome,cor,ordem) VALUES (2,'Média','#2196f3',2); 

INSERT INTO prioridade (id,nome,cor,ordem) VALUES (3,'Baixa','#4caf50',3); 

SET IDENTITY_INSERT prioridade OFF; 

SET IDENTITY_INSERT produto ON; 

INSERT INTO produto (id,nome,ativo) VALUES (1,'ERP','T'); 

INSERT INTO produto (id,nome,ativo) VALUES (2,'CRM','T'); 

INSERT INTO produto (id,nome,ativo) VALUES (3,'E-Commerce','T'); 

INSERT INTO produto (id,nome,ativo) VALUES (4,'Site','T'); 

SET IDENTITY_INSERT produto OFF; 

SET IDENTITY_INSERT segmento ON; 

INSERT INTO segmento (id,nome) VALUES (1,'Setor público'); 

INSERT INTO segmento (id,nome) VALUES (2,'Serviços'); 

INSERT INTO segmento (id,nome) VALUES (3,'Agro'); 

INSERT INTO segmento (id,nome) VALUES (4,'Alimentação'); 

INSERT INTO segmento (id,nome) VALUES (5,'Metal mecânico'); 

INSERT INTO segmento (id,nome) VALUES (6,'Químico'); 

INSERT INTO segmento (id,nome) VALUES (7,'Construção civil'); 

SET IDENTITY_INSERT segmento OFF; 

SET IDENTITY_INSERT status ON; 

INSERT INTO status (id,nome,cor,estado_inicial,estado_final,ativo) VALUES (1,'Aberto','#009688','T','F','T'); 

INSERT INTO status (id,nome,cor,estado_inicial,estado_final,ativo) VALUES (2,'Em atendimento','#4caf50','F','F','T'); 

INSERT INTO status (id,nome,cor,estado_inicial,estado_final,ativo) VALUES (3,'Aguardando','#2196f3','F','F','T'); 

INSERT INTO status (id,nome,cor,estado_inicial,estado_final,ativo) VALUES (4,'Aguardando cliente','#cddc39','F','F','T'); 

INSERT INTO status (id,nome,cor,estado_inicial,estado_final,ativo) VALUES (5,'Rejeitado','#f44336','F','T','T'); 

INSERT INTO status (id,nome,cor,estado_inicial,estado_final,ativo) VALUES (6,'Fechado','#607d8b','F','T','T'); 

SET IDENTITY_INSERT status OFF; 

INSERT INTO system_group (id,name,uuid) VALUES (1,'Admin',null); 

INSERT INTO system_group (id,name,uuid) VALUES (2,'Documents',null); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (1,1,1); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (2,1,2); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (3,1,3); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (4,1,4); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (5,1,5); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (6,1,6); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (7,1,8); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (8,1,9); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (9,1,11); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (10,1,14); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (11,1,15); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (12,2,10); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (13,2,12); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (14,2,13); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (15,2,16); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (16,2,17); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (17,2,18); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (18,2,19); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (19,2,20); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (20,1,21); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (21,2,22); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (22,2,23); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (23,2,24); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (24,2,25); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (25,1,26); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (26,1,27); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (27,1,28); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (28,1,29); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (29,2,30); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (30,1,31); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (31,1,32); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (32,1,33); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (33,1,34); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (34,1,35); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (35,1,36); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (36,1,37); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (37,1,38); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (38,1,39); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (39,1,40); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (40,1,41); 

INSERT INTO system_group_program (id,system_group_id,system_program_id) VALUES (41,1,42); 

INSERT INTO system_program (id,name,controller) VALUES (1,'System Group Form','SystemGroupForm'); 

INSERT INTO system_program (id,name,controller) VALUES (2,'System Group List','SystemGroupList'); 

INSERT INTO system_program (id,name,controller) VALUES (3,'System Program Form','SystemProgramForm'); 

INSERT INTO system_program (id,name,controller) VALUES (4,'System Program List','SystemProgramList'); 

INSERT INTO system_program (id,name,controller) VALUES (5,'System User Form','SystemUserForm'); 

INSERT INTO system_program (id,name,controller) VALUES (6,'System User List','SystemUserList'); 

INSERT INTO system_program (id,name,controller) VALUES (7,'Common Page','CommonPage'); 

INSERT INTO system_program (id,name,controller) VALUES (8,'System PHP Info','SystemPHPInfoView'); 

INSERT INTO system_program (id,name,controller) VALUES (9,'System ChangeLog View','SystemChangeLogView'); 

INSERT INTO system_program (id,name,controller) VALUES (10,'Welcome View','WelcomeView'); 

INSERT INTO system_program (id,name,controller) VALUES (11,'System Sql Log','SystemSqlLogList'); 

INSERT INTO system_program (id,name,controller) VALUES (12,'System Profile View','SystemProfileView'); 

INSERT INTO system_program (id,name,controller) VALUES (13,'System Profile Form','SystemProfileForm'); 

INSERT INTO system_program (id,name,controller) VALUES (14,'System SQL Panel','SystemSQLPanel'); 

INSERT INTO system_program (id,name,controller) VALUES (15,'System Access Log','SystemAccessLogList'); 

INSERT INTO system_program (id,name,controller) VALUES (16,'System Message Form','SystemMessageForm'); 

INSERT INTO system_program (id,name,controller) VALUES (17,'System Message List','SystemMessageList'); 

INSERT INTO system_program (id,name,controller) VALUES (18,'System Message Form View','SystemMessageFormView'); 

INSERT INTO system_program (id,name,controller) VALUES (19,'System Notification List','SystemNotificationList'); 

INSERT INTO system_program (id,name,controller) VALUES (20,'System Notification Form View','SystemNotificationFormView'); 

INSERT INTO system_program (id,name,controller) VALUES (21,'System Document Category List','SystemDocumentCategoryFormList'); 

INSERT INTO system_program (id,name,controller) VALUES (22,'System Document Form','SystemDocumentForm'); 

INSERT INTO system_program (id,name,controller) VALUES (23,'System Document Upload Form','SystemDocumentUploadForm'); 

INSERT INTO system_program (id,name,controller) VALUES (24,'System Document List','SystemDocumentList'); 

INSERT INTO system_program (id,name,controller) VALUES (25,'System Shared Document List','SystemSharedDocumentList'); 

INSERT INTO system_program (id,name,controller) VALUES (26,'System Unit Form','SystemUnitForm'); 

INSERT INTO system_program (id,name,controller) VALUES (27,'System Unit List','SystemUnitList'); 

INSERT INTO system_program (id,name,controller) VALUES (28,'System Access stats','SystemAccessLogStats'); 

INSERT INTO system_program (id,name,controller) VALUES (29,'System Preference form','SystemPreferenceForm'); 

INSERT INTO system_program (id,name,controller) VALUES (30,'System Support form','SystemSupportForm'); 

INSERT INTO system_program (id,name,controller) VALUES (31,'System PHP Error','SystemPHPErrorLogView'); 

INSERT INTO system_program (id,name,controller) VALUES (32,'System Database Browser','SystemDatabaseExplorer'); 

INSERT INTO system_program (id,name,controller) VALUES (33,'System Table List','SystemTableList'); 

INSERT INTO system_program (id,name,controller) VALUES (34,'System Data Browser','SystemDataBrowser'); 

INSERT INTO system_program (id,name,controller) VALUES (35,'System Menu Editor','SystemMenuEditor'); 

INSERT INTO system_program (id,name,controller) VALUES (36,'System Request Log','SystemRequestLogList'); 

INSERT INTO system_program (id,name,controller) VALUES (37,'System Request Log View','SystemRequestLogView'); 

INSERT INTO system_program (id,name,controller) VALUES (38,'System Administration Dashboard','SystemAdministrationDashboard'); 

INSERT INTO system_program (id,name,controller) VALUES (39,'System Log Dashboard','SystemLogDashboard'); 

INSERT INTO system_program (id,name,controller) VALUES (40,'System Session dump','SystemSessionDumpView'); 

INSERT INTO system_program (id,name,controller) VALUES (41,'Files diff','SystemFilesDiff'); 

INSERT INTO system_program (id,name,controller) VALUES (42,'System Information','SystemInformationView'); 

INSERT INTO system_unit (id,name,connection_name) VALUES (1,'Matriz','matriz'); 

INSERT INTO system_user_group (id,system_user_id,system_group_id) VALUES (1,1,1); 

INSERT INTO system_user_group (id,system_user_id,system_group_id) VALUES (2,2,2); 

INSERT INTO system_user_group (id,system_user_id,system_group_id) VALUES (3,1,2); 

INSERT INTO system_user_program (id,system_user_id,system_program_id) VALUES (1,2,7); 

INSERT INTO system_users (id,name,login,password,email,frontpage_id,system_unit_id,active,accepted_term_policy_at,accepted_term_policy) VALUES (1,'Administrator','admin','21232f297a57a5a743894a0e4a801fc3','admin@admin.net',10,null,'Y','',''); 

INSERT INTO system_users (id,name,login,password,email,frontpage_id,system_unit_id,active,accepted_term_policy_at,accepted_term_policy) VALUES (2,'User','user','ee11cbb19052e40b07aac0ca060c23ee','user@user.net',7,null,'Y','',''); 

INSERT INTO system_user_unit (id,system_user_id,system_unit_id) VALUES (1,1,1); 

SET IDENTITY_INSERT template ON; 

INSERT INTO template (id,chave,template,titulo) VALUES (1,'EMAIL_ABERTURA_CHAMADO','Novo chamado aberto para a categoria {$categoria_nome}<br/> <br/> <br/> ID: <b>{$id}</b><br/> Solicitante: <b>{$solicitante}</b><br/> <br/> {$observacao_abertura}<br/> <br/> <br/>','Novo chamado'); 

INSERT INTO template (id,chave,template,titulo) VALUES (2,'EMAIL_FECHAMENTO_CHAMADO','Chamado finalizado<br/> <br/> <br/> ID: <b>{$id}</b><br/> Situação: <b>{$estado}</b><br/> <br/> {$observacao_finalizacao}<br/> <br/> <br/>','Chamado finalizado'); 

INSERT INTO template (id,chave,template,titulo) VALUES (3,'NOTIFICACAO_NOVA_NOTA',' Nova nota',' Nova nota'); 

INSERT INTO template (id,chave,template,titulo) VALUES (4,'EMAIL_NOVA_NOTA',' Nova nota',' Nova nota'); 

SET IDENTITY_INSERT template OFF; 

SET IDENTITY_INSERT tipo_problema ON; 

INSERT INTO tipo_problema (id,nome,ativo) VALUES (1,'Software indisponivel','T'); 

INSERT INTO tipo_problema (id,nome,ativo) VALUES (2,'Regra de negócio falha','T'); 

INSERT INTO tipo_problema (id,nome,ativo) VALUES (3,'Bug','T'); 

INSERT INTO tipo_problema (id,nome,ativo) VALUES (4,'Erro em Tela','T'); 

INSERT INTO tipo_problema (id,nome,ativo) VALUES (5,'Computador não liga','T'); 

INSERT INTO tipo_problema (id,nome,ativo) VALUES (6,'Relatório errado','T'); 

INSERT INTO tipo_problema (id,nome,ativo) VALUES (7,'Problemas de rede','T'); 

SET IDENTITY_INSERT tipo_problema OFF; 

SET IDENTITY_INSERT tipo_solucao ON; 

INSERT INTO tipo_solucao (id,nome,ativo) VALUES (1,'Instruções ao usuário','T'); 

INSERT INTO tipo_solucao (id,nome,ativo) VALUES (2,'Corrigido com patch','T'); 

INSERT INTO tipo_solucao (id,nome,ativo) VALUES (3,'Adicionado ao roadmap','T'); 

INSERT INTO tipo_solucao (id,nome,ativo) VALUES (4,'Serviços reiniciados','T'); 

INSERT INTO tipo_solucao (id,nome,ativo) VALUES (5,'Manutenção em equipamento','T'); 

INSERT INTO tipo_solucao (id,nome,ativo) VALUES (6,'Substituição de equipamento','T'); 

SET IDENTITY_INSERT tipo_solucao OFF; 
