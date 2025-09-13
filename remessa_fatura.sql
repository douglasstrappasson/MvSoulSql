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
	rf.CD_REMESSA 				AS cd_remessa , 
	rf.DT_ABERTURA 				AS dt_abertura_remessa ,
	rf.DT_FECHAMENTO 			AS dt_fechamento_remessa ,
	rf.CD_FATURA 				AS cd_fatura ,
	rf.DT_ENTREGA_DA_FATURA 	AS dt_entrega_da_fatura ,
	rf.DT_PAGAMENTO 			AS dt_pagamento_fatura ,
	rf.CD_AGRUPAMENTO 			AS cd_agrupamento ,
	rf.SN_FECHADA 				AS sn_remessa_fechada ,
	rf.DT_PREVISTA_PARA_PGTO 	AS dt_prevista_pagamento_remessa,
	rf.SN_PAGA 					AS sn_remessa_paga ,
	rf.SN_DIAGNO 				AS sn_diagno_remessa ,
	rf.DT_IMPORTACAO_FNFI 		AS dt_importa_remessa_financeiro ,
	rf.CD_CON_REC 				AS cd_con_rec_remessa ,
	rf.NM_USUARIO_FECHOU 		AS usuario_fechou_remessa ,
	rf.DT_ENVIO_FISICO 			AS dt_envio_fisico ,
	rf.DS_LOTE_TISS 			AS lote_tiss ,
	rf.DS_PROTOCOLO_RECEB_TISS 	AS protocolo_receb_tiss
FROM dbamv.REMESSA_FATURA rf
WHERE rf.DT_ABERTURA > TO_DATE('31/12/2020', 'DD/MM/YYYY') 
