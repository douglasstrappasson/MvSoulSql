-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
-- CONSUMO DE PRODUTOS DO ESTOQUE
-- Autor: Douglas Fernando Strappasson
-- Data: 26 de jun. de 2025
-- Versão: 2.0
--
-- Descrição: ESTE SCRIPT COLETA INFORMAÇÕES SOBRE CONSUMOS NOS ESTOQUES, 
-- INCLUINDO DISPENÇÕES PARA PACIENTE E SETORES, MOVIMENTOS DE EMPRESTIMOS, 
-- BAIXAS E DOAÇÕES.
--
-- Ajuda: o custo médio que está sendo apresentado é o custo médio mensal.
-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
SELECT 
	ie.CD_MVTO_ESTOQUE ,
	ie.DH_MVTO_ESTOQUE ,
	me.CD_ESTOQUE ,
	e.DS_ESTOQUE ,
	me.CD_SETOR ,
	s.NM_SETOR ,
	ep.CD_ESPECIE ,
	ep.DS_ESPECIE ,
	ie.CD_PRODUTO									AS CD_PRODUTO ,
	p.DS_PRODUTO									AS DS_PRODUTO ,
	me.TP_MVTO_ESTOQUE ,
	ie.CD_UNI_PRO ,
	cmm.VL_CUSTO_MEDIO ,
	ie.QT_MOVIMENTACAO ,
	up.VL_FATOR ,
	ie.QT_MOVIMENTACAO * up.VL_FATOR 				AS QTD_TOTAL
FROM dbamv.MVTO_ESTOQUE me
INNER JOIN dbamv.ITMVTO_ESTOQUE ie 			ON ie.CD_MVTO_ESTOQUE = me.CD_MVTO_ESTOQUE 
INNER JOIN dbamv.ESTOQUE e 					ON e.CD_ESTOQUE 		= me.CD_ESTOQUE 
INNER JOIN dbamv.PRODUTO p 					ON p.CD_PRODUTO 		= ie.CD_PRODUTO
INNER JOIN dbamv.ESPECIE ep 				ON ep.CD_ESPECIE 		= p.CD_ESPECIE 
LEFT  JOIN dbamv.UNI_PRO up 				ON up.CD_UNI_PRO		= ie.CD_UNI_PRO
LEFT  JOIN dbamv.SETOR s 					ON s.CD_SETOR 			= me.CD_SETOR 
LEFT  JOIN (
	SELECT 
		c.CD_PRODUTO ,
		c.CD_CUSTO_MEDIO_MENSAL ,
		c.VL_CUSTO_MEDIO ,
		c.DH_CUSTO_MEDIO 							AS DT_INICIAL_CUSTO,
		COALESCE(
			LAG(c.DH_CUSTO_MEDIO, 1) 
			OVER(
				PARTITION BY c.CD_PRODUTO 
				ORDER BY c.DH_CUSTO_MEDIO DESC   
			) ,
			SYSDATE 
		)  											AS DT_FINAL_CUSTO
	FROM dbamv.CUSTO_MEDIO_MENSAL c
	WHERE 1=1	
	ORDER BY   c.DH_CUSTO_MEDIO DESC
) cmm 		ON ie.DH_MVTO_ESTOQUE  
	   BETWEEN cmm.DT_INICIAL_CUSTO AND cmm.DT_FINAL_CUSTO
	       AND cmm.CD_PRODUTO = ie.CD_PRODUTO
WHERE 1=1
AND ep.CD_ESPECIE NOT IN 7 -- (7 - MATERIAL PERMANENTE)
AND ie.DH_MVTO_ESTOQUE BETWEEN TO_DATE('01/01/2025 00:00:00', 'DD/MM/YYYY HH24:MI:SS')
						   AND SYSDATE 
--						   AND TO_DATE('30/04/2025 23:59:59', 'DD/MM/YYYY HH24:MI:SS')
--AND ie.CD_MVTO_ESTOQUE IN '3856744'
--AND me.TP_MVTO_ESTOQUE NOT IN 'T'	-- ('T' = 'TRANSFERENCIA')
--AND me.TP_MVTO_ESTOQUE IN 'E'	-- ('E' = 'EMPRESTIMO')		--'E' -- não consideramos os empréstimos??? 
--AND me.TP_MVTO_ESTOQUE IN 'X'	-- ('X' = 'BAIXAS')
--AND me.TP_MVTO_ESTOQUE IN ('C', 'D')	-- ('S' = 'SAIDA SETOR')
--AND me.CD_SETOR NOT IN '2'
--AND me.CD_ESTOQUE = 2
--AND ie.CD_PRODUTO  IN 1129 --(64318, 64323, 64319, 64321)  --IN '72342' --'57178' -- '6884' -- '38044' --'63398'  --'50834' --'10441' -- '1401' -- '848' -- '22744' -- '3928' -- '22744' -- '24905'
--AND ep.CD_ESPECIE IN 3	-- (3 - OPME)
--AND ep.CD_ESPECIE IN (1, 2, 3)	-- (1 - MEDICAMENTOS)	