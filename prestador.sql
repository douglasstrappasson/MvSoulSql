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
	p.CD_PRESTADOR 			AS cd_prestador ,
	p.NM_PRESTADOR 			AS prestador ,
	p.CD_CONSELHO 			AS cd_conselho ,
	p.DS_CODIGO_CONSELHO 	AS nr_conselho ,
	p.CD_TIP_PRESTA 		AS cd_tipo_prestador 
FROM dbamv.PRESTADOR p 