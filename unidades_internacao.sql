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
	ui.CD_UNID_INT 		AS cd_unidade_internacao ,
	ui.DS_UNID_INT 		AS unidade_internacao ,
	ui.CD_SETOR 		AS cd_setor_unidade_internacao 
FROM dbamv.UNID_INT ui 