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
	'HOSPITALAR'					AS tipo_conta ,
	rf.CD_ATENDIMENTO 				AS atendimento ,
	rf.CD_CONVENIO 					AS cd_conveio ,
	irf.CD_REG_FAT 					AS cd_conta_atendimento ,
	irf.CD_LANCAMENTO 				AS cd_lancamento ,
	irf.DT_LANCAMENTO 				AS dt_lancamento ,
	rf.DT_INICIO 					AS dt_inicio_conta ,
	rf.DT_FINAL 					AS dt_fim_conta ,
	irf.QT_LANCAMENTO 				AS qtd_lancamento ,
	irf.VL_UNITARIO 				AS vl_unitario , 
	irf.VL_TOTAL_CONTA 				AS vl_total_item_conta ,
	rf.VL_TOTAL_CONTA 				AS vl_total_conta ,
	rf.VL_CONTA_NO_FECHAMENTO 		AS vl_fechamento_conta ,
	irf.VL_HONORARIO_UNITARIO 		AS vl_repasse_unitario , 
	irf.VL_BASE_HONOR_REPASSE 		AS vl_total_repasse ,
	irf.CD_GRU_FAT 					AS cd_grupo_faturamento ,
	irf.CD_PRO_FAT 					AS cd_produto_fat ,
	irf.CD_PRESTADOR 				AS cd_prestador_conta ,	
	irf.CD_ATI_MED 					AS cd_ati_med ,
	irf.SN_PERTENCE_PACOTE 			AS pertence_pacote ,
	DECODE(
		COALESCE(
			im.TP_PAGAMENTO ,
			irf.TP_PAGAMENTO ,
			'P'
		), 'C', 'CONVÊNIO'
		 , 'F', 'HOSPITAL / FUNCIONÁRIO'
		 , 'P', 'PRODUÇÃO'
		 , 'X', 'PACIENTE')			AS tipo_pagamento ,
	COALESCE(
		im.SN_PACIENTE_PAGA ,
		irf.SN_PACIENTE_PAGA, 'N')	AS sn_paciente_paga ,
	irf.CD_SETOR_PRODUZIU 			AS cd_setor_produzido ,
	irf.CD_SETOR 					AS cd_setor ,
	irf.SN_HORARIO_ESPECIAL 		AS sn_horario_especial ,
	irf.CD_USUARIO 					AS usuario_lancamento ,
	irf.CD_MVTO 					AS cd_mvto ,
	irf.TP_MVTO 					AS tipo_movimento ,
	irf.VL_NOTA 					AS vl_nota ,
	irf.ID_IT_ENVIO 				AS id_it_envio ,
	rf.SN_FECHADA 					AS sn_conta_fechada ,
	rf.SN_DIAGNO 					AS sn_diagno ,
	rf.CD_GUIA 						AS cd_guia_autorizacao ,
	rf.CD_REMESSA 					AS cd_remessa_convenio ,
	rf.SN_CONTA_CALCULADA 			AS sn_conta_calculada ,
	rf.DT_FECHAMENTO 				AS dt_fechamento_conta ,
	rf.NM_USUARIO_FECHOU 			AS usuario_fechou_conta 
FROM dbamv.ITREG_FAT irf
INNER JOIN dbamv.REG_FAT rf 			ON rf.CD_REG_FAT 					= irf.CD_REG_FAT 
LEFT  JOIN dbamv.ITLAN_MED im 			ON im.CD_REG_FAT 					= irf.CD_REG_FAT 
										AND im.CD_LANCAMENTO 				= irf.CD_LANCAMENTO 
WHERE 1=1
AND COALESCE(rf.SN_DIAGNO, 'N')  	= 'N'
AND TRUNC(irf.DT_LANCAMENTO) BETWEEN TO_DATE('01/01/2024', 'DD/MM/YYYY') AND  TO_DATE('03/01/2024', 'DD/MM/YYYY') --TRUNC(SYSDATE)