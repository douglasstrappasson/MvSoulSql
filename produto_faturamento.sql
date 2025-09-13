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
	pf.CD_PRO_FAT 		AS cd_produto_fatura ,
	pf.DS_PRO_FAT 		AS produto_fatura ,
	pf.DS_UNIDADE 		AS unidade_medida ,
	pf.CD_GRU_PRO 		AS cd_grupo_produto ,
	pf.CD_POR_ANE 		AS cd_porte_anestesico ,
	pf.SN_PACOTE 		AS sn_produto_pacote ,
	pf.SN_ATIVO 		AS sn_produto_ativo ,
	pf.SN_PARTO 		AS sn_parto 
FROM dbamv.PRO_FAT pf 