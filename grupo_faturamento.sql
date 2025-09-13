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
	gf.CD_GRU_FAT 	AS cd_grupo_faturamento ,
	gf.DS_GRU_FAT 	AS grupo_faturamento ,
	gf.CD_ITEM_RES 	AS cd_item_res 
FROM dbamv.GRU_FAT gf 