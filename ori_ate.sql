-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
-- [Nome do Script SQL]
-- Autor: Douglas Fernando Strappasson
-- Data: 27 de ago. de 2024
-- Versão: [Número da versão, se aplicável]
--
-- Descrição: [Breve descrição do objetivo do script]
--
-- Ajuda: [Breve ajuda caso, se aplicável]
--		
-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
SELECT 
	oa.CD_ORI_ATE 		AS cd_origem_atendimento ,
	oa.DS_ORI_ATE 		AS origem_atendimento ,
	oa.TP_ORIGEM		AS tp_origem_atendimento ,
	oa.CD_SETOR 		AS cd_setor_ori_ate ,
	oa.CD_COPA 			AS cd_copa_ori_ate
FROM dbamv.ORI_ATE oa 