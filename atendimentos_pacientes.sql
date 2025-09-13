-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
-- [contas_amb_hosp]
-- Autor: Douglas Fernando Strappasson
-- Data: 25 de jun. de 2025
-- Versão: 1.0
--
-- Descrição: Coleta dados dos pacientes e tipo de atendimentos.
--
-- Ajuda: [Breve ajuda caso, se aplicável]
--		
-----------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------
SELECT 
	a.CD_ATENDIMENTO 				AS atendimento ,
	a.CD_PACIENTE 					AS cd_paciente ,
	p.NM_PACIENTE 					AS nome_paciente ,
	p.CD_CIDADE 					AS cd_cidade_paciente ,
	p.TP_SEXO 						AS tp_sexo_paciente ,
	p.TP_ESTADO_CIVIL 				AS tp_estado_civil ,
	p.DT_NASCIMENTO 				AS dt_nascimento_paciente ,
	p.CD_PROFISSAO 					AS cd_profissao_paciente ,
	p.DT_ULTIMA_ATUALIZACAO 		AS dt_atualizacao_paciente ,
	a.CD_CONVENIO 					AS cd_conveio ,
	a.CD_ESPECIALID 				AS cd_especialidade_atendimento ,
	a.CD_CID 						AS cd_cid_atendimento ,
	a.CD_SERVICO 					AS cd_servico_atendimento ,
	DECODE(
		a.TP_ATENDIMENTO, 'A', 'AMBULATORIAL'
						, 'B', 'BUSCA ATIVA'
						, 'E', 'EXTERNO'
						, 'H', 'HOME CARE'
						, 'I', 'INTERNAÇÃO'
						, 'S', 'SUS - AIH'
						, 'U', 'URGÊNCIA'
	) 								AS tipo_atendimento ,
	a.CD_ORI_ATE 					AS cd_origem_atendimento ,
	a.CD_TIPO_INTERNACAO 			AS cd_tipo_internacao ,
	a.CD_PROCEDIMENTO				AS cd_procedimento_atendimento ,
	a.CD_PRO_INT_PROCEDIMENTO_ENTRAD AS cd_procedimento_entrada ,
	a.CD_PROCEDIMENTO_ALTA 			AS cd_procedimento_alta ,
	a.CD_CON_PLA  					AS cd_plano_paciente ,
	a.CD_TIP_ACOM  					AS cd_tipo_acomodacao ,
	a.SN_ACOMPANHANTE 				AS sn_acompanhante ,
	a.SN_RETORNO 					AS sn_retorno ,
	a.CD_LEITO 						AS cd_leito_atendimento ,
	a.NM_USUARIO 					AS usuario_atendimento ,
	a.DT_ATENDIMENTO 				AS dt_atendimento ,
	a.HR_ATENDIMENTO 				AS hr_atendimento ,
	a.DT_DIAG 						AS dt_diag_pa ,
	a.CD_USUARIO_DIAG 				AS usuario_diag_pa ,
	a.DT_ALTA 						AS dt_alta_hospitalar ,
	a.HR_ALTA 						AS hr_alta_hospitalar ,
	a.NM_USUARIO_ALTA 				AS usuario_alta ,
	a.DT_ALTA_MEDICA 				AS dt_alta_medica ,
	a.HR_ALTA_MEDICA 				AS hr_alta_medica ,
	a.NM_USUARIO_ALTA 				AS usuario_alta_medica ,
	a.CD_ESPECIALID_SAIDA 			AS cd_especialidade_alta ,
	a.CD_SERVICO_SAIDA 				AS cd_servico_alta ,
	a.SN_OBITO 						AS sn_obito ,
	a.CD_SETOR_OBITO 				AS cd_setor_obito ,
	a.CD_PRESTADOR  				AS prestador_atendimento
FROM dbamv.ATENDIME a 
INNER JOIN dbamv.PACIENTE p 		ON p.CD_PACIENTE = a.CD_PACIENTE  
WHERE 1=1
AND a.DT_ATENDIMENTO > TO_DATE('31/12/2020', 'DD/MM/YYYY')