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
	c.CD_CONVENIO 		AS cd_convenio ,
	c.NM_CONVENIO 		AS convenio ,
	DECODE(
		c.TP_CONVENIO, 'C', 'CONVENIO'
					 , 'P', 'PARTICULAR'
					 , 'A', 'AMBULATORIAL'
					 , 'H', 'SUS' 
		) 				AS tp_convenio
FROM dbamv.CONVENIO c 