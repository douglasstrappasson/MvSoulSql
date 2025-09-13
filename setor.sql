-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
-- [Nome do Script SQL]
-- Autor: Douglas Fernando Strappasson
-- Data: 28 de ago. de 2024
-- Versão: [Número da versão, se aplicável]
--
-- Descrição: [Breve descrição do objetivo do script]
--
-- Ajuda: [Breve ajuda caso, se aplicável]
--		
-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
SELECT 
	s.CD_SETOR 				AS cd_setor ,
	s.NM_SETOR 				AS setor ,
	s.CD_CEN_CUS 			AS cd_centro_custo_setor ,
	s.CD_GRUPO_DE_CUSTO 	AS cd_grupo_de_custo_setor,
	s.SN_ATIVO 				AS sn_ativo 
FROM dbamv.SETOR s