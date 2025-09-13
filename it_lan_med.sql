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
	im.CD_REG_FAT 				AS cd_reg_fat_im , 
	im.CD_LANCAMENTO 			AS cd_lancamento_im ,
	im.CD_ATI_MED 				AS cd_ati_med_im ,
	im.CD_PRESTADOR 			AS cd_prestador_im ,
	im.VL_ATO 					AS vl_ato_im ,
	im.TP_PAGAMENTO 			AS tp_pagamento_im ,
	im.VL_BASE_REPASSADO 		AS vl_base_repassado_im ,
	im.SN_PACIENTE_PAGA 		AS sn_paciente_paga_im ,
	im.VL_NOTA 					AS vl_nota_im ,
	im.VL_ACRESCIMO 			AS vl_acrescimo_im ,
	im.VL_LIQUIDO 				AS vl_liquido_im ,
	im.VL_BASE_HONOR_REPASSE 	AS vl_base_honorario_repasse 
FROM dbamv.ITLAN_MED im