-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
-- [atendimentos_pacientes]
-- Autor: Douglas Fernando Strappasson
-- Data: 18 de jun. de 2025
-- Versão: 4.0
--
-- Descrição: Coleta os dados Sobre os valores de itens que foram lançados 
-- nas contas hospitalares de internação e urgências ou emergências.
--
-- Ajuda: [Breve ajuda caso, se aplicável]
--		
-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
SELECT 
	*
FROM (	SELECT 
		'AMBULATORIAL'					AS tipo_conta ,
		ira.CD_ATENDIMENTO 				AS atendimento ,
		ira.CD_CONVENIO					AS cd_conveio ,
		ira.CD_REG_AMB 					AS cd_conta_atendimento ,
		TO_CHAR(
			a.DT_ATENDIMENTO, 
			'DD/MM/YYYY') 				AS dt_lancamento ,
		a.DT_ATENDIMENTO 				AS dt_inicio_conta , 
		a.DT_ATENDIMENTO 				AS dt_fim_conta ,
		ira.QT_LANCAMENTO 				AS qtd_lancamento , 
		ira.VL_UNITARIO 				AS vl_unitario , 
		ira.VL_TOTAL_CONTA 				AS vl_total_conta ,
		CASE 
	       	WHEN PF.DS_PRO_FAT LIKE '%HONORARIO%' THEN 7 --HONORÁRIOS MÉDICOS
    		WHEN PF.DS_PRO_FAT LIKE '%PACOTE%'    THEN 8 --PACOTES ESPECIAIS
	       	ELSE ira.CD_GRU_FAT
	    END								AS cd_grupo_faturamento ,
		ira.CD_PRO_FAT 					AS cd_produto_fat ,
		ira.CD_PRESTADOR 				AS cd_prestador_conta ,	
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
		ira.CD_USUARIO 					AS usuario_lancamento ,
		ira.CD_MVTO 					AS cd_mvto ,
		ira.TP_MVTO 					AS tipo_movimento ,
		ira.VL_NOTA 					AS vl_nota ,
		ira.ID_IT_ENVIO 				AS id_it_envio ,
		ra.SN_FECHADA 					AS sn_conta_fechada ,
		ra.CD_GUIA 						AS cd_guia_autorizacao ,
		ra.CD_REMESSA 					AS cd_remessa_convenio ,
		ira.SN_CONTA_CALCULADA 			AS sn_conta_calculada ,
		ira.DT_FECHAMENTO 				AS dt_fechamento_conta ,
		ira.NM_USUARIO_FECHOU 			AS usuario_fechou_conta 
	FROM dbamv.ITREG_AMB ira 
	INNER JOIN dbamv.REG_AMB ra 			ON ra.CD_REG_AMB 		= ira.CD_REG_AMB 
	INNER JOIN dbamv.ATENDIME a 			ON a.CD_ATENDIMENTO 	= ira.CD_ATENDIMENTO 
	INNER JOIN dbamv.PRO_FAT pf 			ON pf.CD_PRO_FAT 		= ira.CD_PRO_FAT 
	INNER JOIN dbamv.CONVENIO C				ON c.CD_CONVENIO 		= ra.CD_CONVENIO 
	WHERE 1=1
	AND ira.SN_PERTENCE_PACOTE 			 = 'N'
	AND COALESCE(ra.SN_DIAGNO, 'N') 	 = 'N'
	AND (	
			COALESCE(ira.TP_PAGAMENTO, 'P') <> 'C'
			OR COALESCE(ira.CD_PRESTADOR, 0) IN ('235', '844') 	
		)
	AND c.TP_CONVENIO <> 'H'
	AND a.DT_ATENDIMENTO BETWEEN TO_DATE('01/01/2023', 'DD/MM/YYYY') AND TRUNC(SYSDATE)    --TRUNC(SYSDATE) --TO_DATE('31/12/2030', 'DD/MM/YYYY')
	-------------------------------------------------------
						UNION ALL 
	-------------------------------------------------------					
	SELECT 
		   'HOSPITALAR'									AS tipo_conta ,
	       SOMA_CONTA_D_RECEITA.ATENDIMENTO 			AS atendimento,    	  
	       SOMA_CONTA_D_RECEITA.CD_CONVENIO				AS cd_convenio,
	       SOMA_CONTA_D_RECEITA.CONTA_ATENDIMENTO 		AS cd_conta_atendimento, 
		   COMPETENCIA 									AS dt_lancamento,
		   dt_inicio_conta ,	
		   dt_fim_conta ,
		   qtd_lancamento ,
		   vl_unitario ,
	       CASE
	           WHEN SN_PERTENCE_PACOTE = 'N'
	                AND CD_GRU_FAT IN ('8')
	           THEN TOTAL_CONTA_D_RECEITA - COALESCE(TOTAL_CONTA_DIARIAS, 0)
	           ELSE TOTAL_CONTA_D_RECEITA
	       END											AS vl_total_conta ,
		   CD_GRU_FAT									AS cd_grupo_faturamento,
		   CD_PRO_FAT									AS cd_produto_fat,
		   CD_PRESTADOR 								AS cd_prestador_conta ,	
	       SN_PERTENCE_PACOTE 							AS pertence_pacote ,
	       DECODE(
			COALESCE(
				tipo_pagamento ,
				'P'
			), 'C', 'CONVÊNIO'
			 , 'F', 'HOSPITAL / FUNCIONÁRIO'
			 , 'P', 'PRODUÇÃO'
			 , 'X', 'PACIENTE')							AS tipo_pagamento ,
		   sn_paciente_paga ,
		   cd_setor_produzido ,
		   CD_SETOR 									AS cd_setor ,
		   usuario_lancamento ,
			cd_mvto ,
			tipo_movimento ,
			vl_nota ,
			id_it_envio ,
			sn_conta_fechada ,
			cd_guia_autorizacao ,
			cd_remessa_convenio ,
			sn_conta_calculada ,
			dt_fechamento_conta ,
			usuario_fechou_conta 
	FROM (
	    SELECT COMPETENCIA,
	           ATENDIMENTO,
	           CD_CONVENIO,
	           CONTA_ATENDIMENTO,
	           NM_SETOR,
	           CD_SETOR,
	           cd_setor_produzido,
	           CD_GRU_FAT,
	           CD_GRU_PRO,
	           CONTA_DE_RECEITA,
	           SN_PERTENCE_PACOTE,
	           CD_PRO_FAT,
	           SUM(
	               CASE
	                   WHEN SN_PERTENCE_PACOTE = 'N'
	                        OR ( CD_GRU_FAT = '1'
							AND SN_PERTENCE_PACOTE = 'S')
							AND ATENDIMENTO IN ( SELECT RF2.CD_ATENDIMENTO
								            FROM  DBAMV.ITREG_FAT IRF2
								            INNER JOIN DBAMV.REG_FAT RF2 ON RF2.CD_REG_FAT = IRF2.CD_REG_FAT
								              WHERE IRF2.CD_GRU_FAT = '8'
								              AND ATENDIMENTO = RF2.CD_ATENDIMENTO)
	               THEN VL_TOTAL_CONTA
	                   ELSE 0
	               END
	           ) AS TOTAL_CONTA_D_RECEITA,           
			   dt_inicio_conta ,
			   dt_fim_conta   ,
			   qtd_lancamento ,
			   vl_unitario ,
			   CD_PRESTADOR,
			   tipo_pagamento,
			   sn_paciente_paga ,
			   usuario_lancamento ,
				cd_mvto ,
				tipo_movimento ,
				vl_nota ,
				id_it_envio ,
				sn_conta_fechada ,
				cd_guia_autorizacao ,
				cd_remessa_convenio ,
				sn_conta_calculada ,
				dt_fechamento_conta ,
				usuario_fechou_conta 
	    FROM (
	        SELECT TO_CHAR(IRF.DT_LANCAMENTO, 'DD/MM/YYYY')					AS COMPETENCIA,
	               RF.CD_ATENDIMENTO 										AS ATENDIMENTO,
	               RF.CD_CONVENIO,
	               RF.CD_REG_FAT	 										AS CONTA_ATENDIMENTO,
	               IRF.CD_PRO_FAT,
	               PF.DS_PRO_FAT,
	               S.NM_SETOR,
	               irf.CD_SETOR,
	               irf.cd_setor_produziu									AS cd_setor_produzido,
	               IRF.SN_PERTENCE_PACOTE								 	AS SN_PERTENCE_PACOTE,
	               IRF.VL_UNITARIO,
	               IRF.QT_LANCAMENTO,
	               COALESCE(IM.TP_PAGAMENTO, IRF.TP_PAGAMENTO) 				AS tipo_pagamento,
	               COALESCE(IM.VL_LIQUIDO, IRF.VL_TOTAL_CONTA) 				AS VL_TOTAL_CONTA,
	               CASE 
			       		WHEN pf.DS_PRO_FAT LIKE '%HONORARIO%' 	THEN 7 --HONORÁRIOS MÉDICOS
			       		WHEN pf.DS_PRO_FAT LIKE '%PACOTE%' 		THEN 8 --PACOTES ESPECIAIS
				       	ELSE irf.CD_GRU_FAT
				   END														AS CD_GRU_FAT,
	               CASE 
	               	WHEN PF.DS_PRO_FAT LIKE '%HONORARIO%' 	THEN 'HONORARIOS MEDICOS'
	               	WHEN PF.DS_PRO_FAT LIKE '%PACOTE%' 		THEN 'PACOTES ESPECIAIS'
	               	ELSE GF.DS_GRU_FAT
	               END				 										AS CONTA_DE_RECEITA,
	               CD_GRU_PRO,
					rf.DT_INICIO 											AS dt_inicio_conta ,
					rf.DT_FINAL 											AS dt_fim_conta ,
					irf.QT_LANCAMENTO 										AS qtd_lancamento ,
					COALESCE(
						irf.CD_PRESTADOR ,
						im.CD_PRESTADOR) 									AS cd_prestador,		
					COALESCE(
						irf.SN_PACIENTE_PAGA, 'N')							AS sn_paciente_paga ,
					irf.CD_USUARIO 											AS usuario_lancamento ,
					irf.CD_MVTO 					AS cd_mvto ,
					irf.TP_MVTO 					AS tipo_movimento ,
					irf.VL_NOTA 					AS vl_nota ,
					irf.ID_IT_ENVIO 				AS id_it_envio ,
					rf.SN_FECHADA 					AS sn_conta_fechada ,
					rf.CD_GUIA 						AS cd_guia_autorizacao ,
					rf.CD_REMESSA 					AS cd_remessa_convenio ,
					rf.SN_CONTA_CALCULADA 			AS sn_conta_calculada ,
					rf.DT_FECHAMENTO 				AS dt_fechamento_conta ,
					rf.NM_USUARIO_FECHOU 			AS usuario_fechou_conta 
	        FROM DBAMV.REG_FAT RF
	        JOIN DBAMV.ITREG_FAT IRF 			ON RF.CD_REG_FAT 			= IRF.CD_REG_FAT
	        JOIN DBAMV.PRO_FAT PF 				ON IRF.CD_PRO_FAT 			= PF.CD_PRO_FAT
	        JOIN DBAMV.SETOR S 					ON IRF.CD_SETOR_PRODUZIU 	= S.CD_SETOR
	        JOIN DBAMV.GRU_FAT GF 				ON IRF.CD_GRU_FAT 			= GF.CD_GRU_FAT
	        LEFT JOIN DBAMV.ITLAN_MED IM 		ON IM.CD_LANCAMENTO 		= IRF.CD_LANCAMENTO 
	        									AND IM.CD_REG_FAT 			= IRF.CD_REG_FAT
	        JOIN DBAMV.CONVENIO C 				ON RF.CD_CONVENIO 			= C.CD_CONVENIO
	        WHERE C.TP_CONVENIO <> 'H'
--	          AND COALESCE(IM.TP_PAGAMENTO, IRF.TP_PAGAMENTO, 'N/A') <> 'C'
              AND (
              		COALESCE(IM.TP_PAGAMENTO, IRF.TP_PAGAMENTO, 'N/A') 	<> 'C'
              		OR COALESCE(IM.CD_PRESTADOR, IRF.CD_PRESTADOR) IN ('235', '844')
              	  )
	          AND COALESCE(RF.SN_DIAGNO, 'N') = 'N'
	          AND TRUNC(IRF.DT_LANCAMENTO) BETWEEN TO_DATE('01/01/2023', 'DD/MM/YYYY') AND TRUNC(SYSDATE)    --TRUNC(SYSDATE) --ESTE É O PERIODO QUE SERÁ CALCULADO
	    ) CONTAS
	    GROUP BY 
	    	COMPETENCIA, 
	    	ATENDIMENTO, 
	    	CONTA_ATENDIMENTO, 
	    	NM_SETOR, 
	    	CD_CONVENIO, 
	    	CD_SETOR, 
	    	cd_setor_produzido ,
	    	CD_GRU_FAT, 
	    	CD_GRU_PRO, 
	    	CONTA_DE_RECEITA, 
	    	SN_PERTENCE_PACOTE, 
	    	CD_PRO_FAT,    	          
		   	dt_inicio_conta ,
		   	dt_fim_conta ,
		   	QT_LANCAMENTO ,
			VL_UNITARIO ,
			CD_PRESTADOR,
			tipo_pagamento,
			sn_paciente_paga ,
			usuario_lancamento ,
			cd_mvto ,
			tipo_movimento ,
			vl_nota ,
			id_it_envio ,
			sn_conta_fechada ,
			cd_guia_autorizacao ,
			cd_remessa_convenio ,
			sn_conta_calculada ,
			dt_fechamento_conta ,
			usuario_fechou_conta 
	) SOMA_CONTA_D_RECEITA
	INNER JOIN (
	    SELECT ATENDIMENTO,
	    SUM(
	       CASE
	           WHEN SN_PERTENCE_PACOTE = 'S'
	           		  AND CD_GRU_FAT = '1'
				  AND ATENDIMENTO IN ( SELECT RF2.CD_ATENDIMENTO
								            FROM  DBAMV.ITREG_FAT IRF2
								            INNER JOIN DBAMV.REG_FAT RF2 ON RF2.CD_REG_FAT = IRF2.CD_REG_FAT
								              WHERE IRF2.CD_GRU_FAT = '8'
								              AND ATENDIMENTO = RF2.CD_ATENDIMENTO) 
	           THEN VL_TOTAL_CONTA
	           ELSE 0
	       END
	   ) AS TOTAL_CONTA_DIARIAS
	    FROM (
	        SELECT TO_CHAR(IRF.DT_LANCAMENTO, 'DD/MM/YYYY') 			  	AS COMPETENCIA,
	               RF.CD_ATENDIMENTO 										AS ATENDIMENTO,
	               RF.CD_CONVENIO,
	               RF.CD_REG_FAT	 										AS CONTA_ATENDIMENTO ,
	               IRF.SN_PERTENCE_PACOTE								 	AS SN_PERTENCE_PACOTE,
	               IRF.VL_UNITARIO,
	               IRF.QT_LANCAMENTO,
	               COALESCE(
						irf.CD_PRESTADOR ,
						im.CD_PRESTADOR) 									AS cd_prestador,
	               IRF.TP_PAGAMENTO,
	               COALESCE(IM.VL_LIQUIDO, IRF.VL_TOTAL_CONTA) 			  	AS VL_TOTAL_CONTA,
	               CASE 
			       		WHEN pf.DS_PRO_FAT LIKE '%HONORARIO%' 		THEN 7 --HONORÁRIOS MÉDICOS
			       		WHEN pf.DS_PRO_FAT  LIKE '%PACOTE%' 		THEN 8 --PACOTES ESPECIAIS
				       	ELSE irf.CD_GRU_FAT
				   END														AS CD_GRU_FAT,
	               CASE 
	               		WHEN PF.DS_PRO_FAT LIKE '%HONORARIO%' 	THEN 'HONORARIOS MEDICOS'
	               		WHEN PF.DS_PRO_FAT LIKE '%PACOTE%' 		THEN 'PACOTES ESPECIAIS'
	               		ELSE GF.DS_GRU_FAT
	               END														AS CONTA_DE_RECEITA,
	               CD_GRU_PRO,
	               IRF.CD_PRO_FAT,
				   rf.DT_INICIO 											AS dt_inicio_conta ,
				   rf.DT_FINAL 												AS dt_fim_conta        
	        FROM DBAMV.REG_FAT RF
	        JOIN DBAMV.ITREG_FAT IRF 					ON RF.CD_REG_FAT 			= IRF.CD_REG_FAT
	        JOIN DBAMV.PRO_FAT PF 						ON IRF.CD_PRO_FAT 			= PF.CD_PRO_FAT
	        JOIN DBAMV.SETOR S 							ON IRF.CD_SETOR_PRODUZIU    = S.CD_SETOR
	        JOIN DBAMV.GRU_FAT GF 						ON IRF.CD_GRU_FAT 			= GF.CD_GRU_FAT
	        LEFT JOIN DBAMV.ITLAN_MED IM 				ON IM.CD_LANCAMENTO 		= IRF.CD_LANCAMENTO 
	        											AND IM.CD_REG_FAT 			= IRF.CD_REG_FAT
	        JOIN DBAMV.CONVENIO C 						ON RF.CD_CONVENIO 			= C.CD_CONVENIO
	        WHERE C.TP_CONVENIO <> 'H'
--	          AND COALESCE(IM.TP_PAGAMENTO, IRF.TP_PAGAMENTO, 'N/A') <> 'C'
              AND (
              		COALESCE(IM.TP_PAGAMENTO, IRF.TP_PAGAMENTO, 'N/A') 	<> 'C'
              		OR COALESCE(IM.CD_PRESTADOR, IRF.CD_PRESTADOR) IN ('235', '844')
              	  )
	          AND COALESCE(RF.SN_DIAGNO, 'N') = 'N'
	          AND TRUNC(IRF.DT_LANCAMENTO) BETWEEN TO_DATE('01/01/2023', 'DD/MM/YYYY') AND TRUNC(SYSDATE)    --TRUNC(SYSDATE) --ESTE É O PERIODO QUE SERÁ CALCULADO
	    ) CONTAS
	    GROUP BY ATENDIMENTO
	) SOMA_DIARIAS_PACOTE ON SOMA_CONTA_D_RECEITA.ATENDIMENTO = SOMA_DIARIAS_PACOTE.ATENDIMENTO
	-------------------------------------------------------
						UNION ALL 
	-------------------------------------------------------					
	SELECT 
		'HOSPITALAR'					AS tipo_conta ,
		rf.CD_ATENDIMENTO 				AS atendimento ,
		rf.CD_CONVENIO 					AS cd_conveio ,
		irf.CD_REG_FAT 					AS cd_conta_atendimento ,
		TO_CHAR(
			irf.DT_LANCAMENTO, 
			'DD/MM/YYYY') 				AS dt_lancamento ,
		rf.DT_INICIO 					AS dt_inicio_conta ,
		rf.DT_FINAL 					AS dt_fim_conta ,
		irf.QT_LANCAMENTO 				AS qtd_lancamento ,
		irf.VL_UNITARIO 				AS vl_unitario , 
		COALESCE(
			CASE --verifica qual o procedimento, um é referente aos honorários do TIPO 1 'x170' e o outro é dO TIPO 2 'x70' válido apenas credenciado.
				WHEN irf.CD_PRO_FAT = '00040010' THEN irf.QT_LANCAMENTO * 170    
			    WHEN irf.CD_PRO_FAT = '00049999' THEN irf.QT_LANCAMENTO * 70
		    END ,
			im.VL_LIQUIDO, 
			irf.VL_TOTAL_CONTA, 0) 		AS vl_total_conta ,
		CASE 
	       	WHEN pf.DS_PRO_FAT 	LIKE '%HONORARIO%' 		THEN 7 --HONORÁRIOS MÉDICOS
       		WHEN pf.DS_PRO_FAT  LIKE '%PACOTE%' 		THEN 8 --PACOTES ESPECIAIS
	       	ELSE irf.CD_GRU_FAT
	    END								AS cd_grupo_faturamento ,
		irf.CD_PRO_FAT 					AS cd_produto_fat ,
		COALESCE(
			irf.CD_PRESTADOR ,
			im.CD_PRESTADOR) 			AS cd_prestador_conta ,	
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
		irf.CD_USUARIO 					AS usuario_lancamento ,
		irf.CD_MVTO 					AS cd_mvto ,
		irf.TP_MVTO 					AS tipo_movimento ,
		irf.VL_NOTA 					AS vl_nota ,
		irf.ID_IT_ENVIO 				AS id_it_envio ,
		rf.SN_FECHADA 					AS sn_conta_fechada ,
		rf.CD_GUIA 						AS cd_guia_autorizacao ,
		rf.CD_REMESSA 					AS cd_remessa_convenio ,
		rf.SN_CONTA_CALCULADA 			AS sn_conta_calculada ,
		rf.DT_FECHAMENTO 				AS dt_fechamento_conta ,
		rf.NM_USUARIO_FECHOU 			AS usuario_fechou_conta 
	FROM dbamv.ITREG_FAT irf
	INNER JOIN dbamv.REG_FAT rf 			ON rf.CD_REG_FAT 			= irf.CD_REG_FAT 
	INNER JOIN dbamv.PRO_FAT pf 			ON pf.CD_PRO_FAT 			= irf.CD_PRO_FAT 
	INNER JOIN dbamv.CONVENIO c				ON c.CD_CONVENIO 			= rf.CD_CONVENIO 
	LEFT  JOIN dbamv.ITLAN_MED im 			ON im.CD_REG_FAT 			= irf.CD_REG_FAT 
											AND im.CD_LANCAMENTO 		= irf.CD_LANCAMENTO 
	WHERE 1=1
	AND COALESCE(rf.SN_DIAGNO, 'N')  	= 'N'
	AND COALESCE(im.TP_PAGAMENTO, irf.TP_PAGAMENTO, 'C') <> 'P'  -- PARA ESTES PROCEDIMENTOS VAMOS CONSIDERAR APENAS OS CREDENCIADOS POIS OS NÃO CREDENCIADOS JÁ ESTÃO SENDO CONSIDERADO NA PRIMEIRA PARTE DO SCRIPT
	AND c.TP_CONVENIO <> 'H'
	--AND irf.SN_PERTENCE_PACOTE = 'N'    --devemos considerar os honorários dentro do pacote? R: sim, pois quando está dentro do pacote, a cooperclin que vai pagar ao médico. somente nesta parte do script.
	AND (irf.CD_PRO_FAT IN ('00040010', '00049999') OR irf.CD_PRESTADOR IN ('235', '844'))--QUANDO FOR UM DESTES PROCEDIMENTOS OU PRESTADORES DEVEMOS CONSIDERAR OS CREDENCIADOS.
	AND c.CD_CONVENIO IN ('4', '45', '8', '7', '5') --SÓ VAI SER PAGO O VALOR DIFERENTE PARA ESTES CONVÊNIOS (UNIMEDS)
	AND irf.DT_LANCAMENTO BETWEEN TO_DATE('01/01/2023', 'DD/MM/YYYY') AND TRUNC(SYSDATE)    --TRUNC(SYSDATE)
	-------------------------------------------------------
						UNION ALL 
	-------------------------------------------------------					
	SELECT 
		'HOSPITALAR'					AS tipo_conta ,
		rf.CD_ATENDIMENTO 				AS atendimento ,
		rf.CD_CONVENIO 					AS cd_conveio ,
		irf.CD_REG_FAT 					AS cd_conta_atendimento ,
		TO_CHAR(
			irf.DT_LANCAMENTO, 
			'DD/MM/YYYY') 				AS dt_lancamento ,
		rf.DT_INICIO 					AS dt_inicio_conta ,
		rf.DT_FINAL 					AS dt_fim_conta ,
		irf.QT_LANCAMENTO 				AS qtd_lancamento ,
		irf.VL_UNITARIO 				AS vl_unitario , 
		COALESCE(
			im.VL_LIQUIDO, 
			irf.VL_TOTAL_CONTA, 0) 		AS vl_total_conta ,
		CASE 
	       	WHEN pf.DS_PRO_FAT LIKE '%HONORARIO%' 		THEN 7 --HONORÁRIOS MÉDICOS
       		WHEN pf.DS_PRO_FAT  LIKE '%PACOTE%' 		THEN 8 --PACOTES ESPECIAIS
	       	ELSE irf.CD_GRU_FAT
	    END								AS cd_grupo_faturamento ,
		irf.CD_PRO_FAT 					AS cd_produto_fat ,
		COALESCE(
			irf.CD_PRESTADOR ,
			im.CD_PRESTADOR) 			AS cd_prestador_conta ,	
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
		irf.CD_USUARIO 					AS usuario_lancamento ,
		irf.CD_MVTO 					AS cd_mvto ,
		irf.TP_MVTO 					AS tipo_movimento ,
		irf.VL_NOTA 					AS vl_nota ,
		irf.ID_IT_ENVIO 				AS id_it_envio ,
		rf.SN_FECHADA 					AS sn_conta_fechada ,
		rf.CD_GUIA 						AS cd_guia_autorizacao ,
		rf.CD_REMESSA 					AS cd_remessa_convenio ,
		rf.SN_CONTA_CALCULADA 			AS sn_conta_calculada ,
		rf.DT_FECHAMENTO 				AS dt_fechamento_conta ,
		rf.NM_USUARIO_FECHOU 			AS usuario_fechou_conta 
	FROM dbamv.ITREG_FAT irf
	INNER JOIN dbamv.REG_FAT rf 			ON rf.CD_REG_FAT 			= irf.CD_REG_FAT 
	INNER JOIN dbamv.PRO_FAT pf 			ON pf.CD_PRO_FAT 			= irf.CD_PRO_FAT 
	INNER JOIN dbamv.CONVENIO c				ON c.CD_CONVENIO 			= rf.CD_CONVENIO 
	LEFT  JOIN dbamv.ITLAN_MED im 			ON im.CD_REG_FAT 			= irf.CD_REG_FAT 
											AND im.CD_LANCAMENTO 		= irf.CD_LANCAMENTO 
	WHERE 1=1
	AND COALESCE(rf.SN_DIAGNO, 'N')  	= 'N'
	AND COALESCE(im.TP_PAGAMENTO, irf.TP_PAGAMENTO, 'C') <> 'P'  -- PARA ESTES PROCEDIMENTOS VAMOS CONSIDERAR APENAS OS CREDENCIADOS POIS OS NÃO CREDENCIADOS JÁ ESTÃO SENDO CONSIDERADO NA PRIMEIRA PARTE DO SCRIPT
	AND c.TP_CONVENIO <> 'H'
	--AND irf.SN_PERTENCE_PACOTE = 'N'    --devemos considerar os honorários dentro do pacote? R: sim, pois quando está dentro do pacote, a cooperclin que vai pagar ao médico. somente nesta parte do script.
	AND (irf.CD_PRO_FAT IN ('00040010', '00049999') OR irf.CD_PRESTADOR IN ('235', '844'))--QUANDO FOR UM DESTES PROCEDIMENTOS OU PRESTADORES DEVEMOS CONSIDERAR OS CREDENCIADOS.
--	AND irf.CD_PRO_FAT IN ('00040010', '00049999') --SOMENTE ESTES PROCEDIMENTOS FICAM PARA O HOSPITAL QUANDO CREDENCIADO.
	AND c.CD_CONVENIO NOT IN ('4', '45', '8', '7', '5') --SÓ VAI SER PAGO O VALOR DIFERENTE PARA ESTES CONVÊNIOS (UNIMEDS) PORTANTO NESTA PARTE VAMOS DESCONSIDERAR
	AND irf.DT_LANCAMENTO BETWEEN TO_DATE('01/01/2023', 'DD/MM/YYYY') AND TRUNC(SYSDATE)    --TRUNC(SYSDATE)
) PRODUZIDO      
WHERE COALESCE(PRODUZIDO.VL_TOTAL_CONTA, 0) > 0
--AND PRODUZIDO.ATENDIMENTO = '0000000'
--AND TO_DATE(DT_LANCAMENTO, 'DD/MM/YYYY') BETWEEN TO_DATE('01/05/2025', 'DD/MM/YYYY') AND TO_DATE('31/05/2025', 'DD/MM/YYYY')--ESTE É O PERIODO QUE SERÁ CALCULADO
--ORDER BY CD_GRUPO_FATURAMENTO 