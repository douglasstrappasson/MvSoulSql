-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
-- [Nome do Script SQL]
-- Autor: Douglas Fernando Strappasson
-- Data: 18 de jun. de 2025
-- Versão: [Número da versão, se aplicável]
--
-- Descrição: [Breve descrição do objetivo do script]
--
-- Ajuda: [Breve ajuda caso, se aplicável]
--		
-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
SELECT 
	cp.CD_CONVENIO 		AS cd_convenio_con_pla,
	cp.CD_CON_PLA 		AS cd_convenio_plano ,
	cp.DS_CON_PLA 		AS plano_convenio 
FROM dbamv.CON_PLA cp