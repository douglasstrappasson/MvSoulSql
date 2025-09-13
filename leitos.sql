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
	l.CD_LEITO 			AS cd_leito ,
	l.DS_LEITO 			AS leito ,
	l.CD_TIP_ACOM 		AS cd_tipo_leito ,
	l.CD_UNID_INT 		AS cd_unidade_internacao ,
	l.TP_SEXO 			AS tp_sexo_leito ,
	l.SN_EXTRA 			AS sn_leito_extra 
FROM dbamv.LEITO l