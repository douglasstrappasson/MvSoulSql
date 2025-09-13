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
	s.CD_SERVICO 		AS cd_servico ,
	s.DS_SERVICO 		AS servico ,
	s.CD_ESPECIALID 	AS cd_especialidade_servico 	
FROM dbamv.SERVICO s