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
	'AMBULATORIAL'					AS tipo_conta ,
	ira.CD_ATENDIMENTO 				AS atendimento ,
	ira.CD_CONVENIO					AS cd_conveio ,
	ira.CD_REG_AMB 					AS cd_conta_atendimento ,
	a.DT_ATENDIMENTO  				AS cd_lancamento ,
	a.DT_ATENDIMENTO  				AS dt_lancamento ,
	a.DT_ATENDIMENTO 				AS dt_inicio_conta ,
	a.DT_ATENDIMENTO 				AS dt_fim_conta ,
	ira.QT_LANCAMENTO 				AS qtd_lancamento ,
	ira.VL_UNITARIO 				AS vl_unitario , 
	ira.VL_TOTAL_CONTA 				AS vl_total_item_conta ,
	ra.VL_TOTAL_CONTA 				AS vl_total_conta ,
	ira.VL_CONTA_NO_FECHAMENTO 		AS vl_fechamento_conta ,
	ira.VL_HONORARIO_UNITARIO 		AS vl_repasse_unitario , 
	ira.VL_BASE_HONOR_REPASSE 		AS vl_total_repasse ,
	ira.CD_GRU_FAT 					AS cd_grupo_faturamento ,
	ira.CD_PRO_FAT 					AS cd_produto_fat ,
	ira.CD_PRESTADOR 				AS cd_prestador_conta ,	
	ira.CD_ATI_MED 					AS cd_ati_med ,
	ira.SN_PERTENCE_PACOTE 			AS pertence_pacote ,
	DECODE(
		COALESCE(
			ira.TP_PAGAMENTO ,
			'P'
		), 'C', 'CONVÊNIO'
		 , 'F', 'HOSPITAL / FUNCIONÁRIO'
		 , 'P', 'PRODUÇÃO'
		 , 'X', 'PACIENTE')			AS tipo_pagamento ,
	COALESCE(
		ira.SN_PACIENTE_PAGA, 'N')	AS sn_paciente_paga ,
	ira.CD_SETOR_PRODUZIU 			AS cd_setor_produzido ,
	ira.CD_SETOR 					AS cd_setor ,
	ira.SN_HORARIO_ESPECIAL 		AS sn_horario_especial ,
	ira.CD_USUARIO 					AS usuario_lancamento ,
	ira.CD_MVTO 					AS cd_mvto ,
	ira.TP_MVTO 					AS tipo_movimento ,
	ira.VL_NOTA 					AS vl_nota ,
	ira.ID_IT_ENVIO 				AS id_it_envio ,
	ra.SN_FECHADA 					AS sn_conta_fechada ,
	ra.SN_DIAGNO 					AS sn_diagno ,
	ra.CD_GUIA 						AS cd_guia_autorizacao ,
	ra.CD_REMESSA 					AS cd_remessa_convenio ,
	ira.SN_CONTA_CALCULADA 			AS sn_conta_calculada ,
	ira.DT_FECHAMENTO 				AS dt_fechamento_conta ,
	ira.NM_USUARIO_FECHOU 			AS usuario_fechou_conta 
FROM dbamv.ITREG_AMB ira 
INNER JOIN dbamv.REG_AMB ra 			ON ra.CD_REG_AMB 		= ira.CD_REG_AMB 
INNER JOIN dbamv.atendime a 			ON a.CD_ATENDIMENTO 	= ira.CD_ATENDIMENTO 
WHERE 1=1
AND NVL(ra.SN_DIAGNO, 'N') = 'N'
AND TRUNC(ira.DT_PRODUCAO) BETWEEN TO_DATE('01/01/2024', 'DD/MM/YYYY') AND  TO_DATE('03/01/2024', 'DD/MM/YYYY') --TRUNC(SYSDATE)