<?xml version="1.0" encoding="UTF-8"?>
<!-- schematron versione: 1.6-->
<schema xmlns="http://purl.oclc.org/dsdl/schematron" 
		xmlns:cda="urn:hl7-org:v3"
        xmlns:iso="http://purl.oclc.org/dsdl/schematron"
        xmlns:sch="http://www.ascc.net/xml/schematron"
        queryBinding="xslt2">
	<title>Schematron Lettera di invito per Vaccinazioni</title>
	<ns prefix="hl7" uri="urn:hl7-org:v3"/>
	<ns prefix="xsi" uri="http://www.w3.org/2001/XMLSchema-instance"/>
	<pattern id="all">


<!--_______________________________________________________________HEADER _____________________________________________________________-->
	
		<!-- ClinicalDocument -->
		<rule context="hl7:ClinicalDocument">
	        <!--Controllo realmCode--> 
			<assert test="count(hl7:realmCode)>=1"
			>ERRORE-1| L'elemento <name/> DEVE avere almeno un elemento 'realmCode'</assert>
			
			<assert test="count(hl7:realmCode[@code='IT'])= 1"
			>ERRORE-2| L'elemento <name/>/realmCode' DEVE avere l'attributo @code valorizzato con 'IT'</assert>
			
			<!--Controllo templateId--> 
			<let name="num_tid" value="count(hl7:templateId)"/>
			<assert test="$num_tid >= 1"
			>ERRORE-3| L'elemento <name/> DEVE avere almeno un elemento di tipo 'templateId'</assert>
			
			<assert test="count(hl7:templateId[@root='2.16.840.1.113883.2.9.10.1.15.1'])= 1 and  count(hl7:templateId[@root='2.16.840.1.113883.2.9.10.1.15.1']/@extension)= 1" 
			>ERRORE-4| Almeno un elemento <name/>/templateId DEVE essere valorizzato attraverso l'attributo @root='2.16.840.1.113883.2.9.10.1.15.1' (id del template nazionale), associato all'attributo @extension che  indica la versione a cui il templateId fa riferimento</assert>

			<!--Controllo code-->	
			<assert test="count(hl7:code[@code='111490-9'][@codeSystem='2.16.840.1.113883.6.1']) = 1"
			>ERRORE-4a| L'elemento <name/>/code DEVE essere valorizzato con l'attributo @code='111490-9' e il @codeSystem='2.16.840.1.113883.6.1'</assert>
			
			
			<!--Warning title--> 
			<assert test="hl7:title='Lettera di invito per vaccinazione'"
			>W001| l'elemento title specifica dovrebbe essere valorizzato a “Lettera di invito per vaccinazione".</assert>
			
			<!--Controllo confidentialityCode--> 
			<assert test="(count(hl7:confidentialityCode[@code='N'][@codeSystem='2.16.840.1.113883.5.25'])= 1) or 
			(count(hl7:confidentialityCode[@code='V'][@codeSystem='2.16.840.1.113883.5.25'])= 1) or (count(hl7:confidentialityCode[@code='R'][@codeSystem='2.16.840.1.113883.5.25'])= 1)"
			>ERRORE-5| L'elemento <name/>/confidentialityCode DEVE avere l'attributo @code valorizzato con 'N' o 'R' o 'V', e il @codeSystem='2.16.840.1.113883.5.25'</assert>
			
			<!--Controllo languageCode-->	
			<assert test="count(hl7:languageCode)=1"
			>ERRORE-6| L'elemento <name/> DEVE contenere un solo elemento 'languageCode' </assert>
			
			<!--Controllo incrociato tra setId-versionNumber e relatedDocument-->  
			<let name="versionNumber" value="hl7:versionNumber/@value"/>
			<assert test="(string(number($versionNumber)) = 'NaN') or
					($versionNumber= '1' and count(hl7:setId)=0) or 
					($versionNumber= '1' and hl7:id/@root = hl7:setId/@root and hl7:id/@extension = hl7:setId/@extension) or
					($versionNumber!= '1' and hl7:id/@root = hl7:setId/@root and hl7:id/@extension != hl7:setId/@extension) or
					(hl7:id/@root != hl7:setId/@root)"
			>ERRORE-7| Se ClinicalDocument.id e ClinicalDocument.setId usano lo stesso dominio di identificazione (@root identico) allora l’attributo @extension del ClinicalDocument.id 
			deve essere diverso da quello del ClinicalDocument.setId a meno che ClinicalDocument.versionNumber non sia uguale ad 1; cioè i valori di setId ed id per un documento clinico coincidono solo per la prima versione di un documento</assert>
			<assert test="(string(number($versionNumber)) ='NaN') or
						  ($versionNumber=1) or 
						  (($versionNumber &gt;1) and count(hl7:relatedDocument)=1)"
			>ERRORE-8| Se l'attributo <name/>/versionNumber/@value è maggiore di 1, l'elemento <name/> DEVE contenere un elemento di tipo 'relatedDocument'</assert>
			
			<!--RECORD TARGET-->
			
			<!--Controllo recordTarget--> 
			<assert test="count(hl7:recordTarget)=1"
			>ERRORE-9| L'elemento <name/> DEVE contenere un solo elemento 'recordTarget' </assert>

			<!--Controllo recordTarget/patientRole/id--> 
			<assert test="count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.2'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.7'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.3'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.18'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.17'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.15'])=1 or 
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.10.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.20.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.30.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.41.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.42.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.50.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.60.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.70.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.80.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.90.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.100.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.110.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.120.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.130.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.140.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.150.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.160.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.170.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.180.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.190.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.200.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.10.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.20.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.30.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.41.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.42.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.50.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.60.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.70.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.80.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.90.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.100.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.110.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.120.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.130.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.140.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.150.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.160.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.170.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.180.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.190.4.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.200.4.1'])=1"
			>ERRORE-9a| L'elemento <name/>/recordTarget/patientRole/id  deve avere l'attributo @root valorizzato tramite uno dei seguenti identificatori Nazionali:
				CF 2.16.840.1.113883.2.9.4.3.2
				TEAM 2.16.840.1.113883.2.9.4.3.7 e 2.16.840.1.113883.2.9.4.3.3
				ENI 2.16.840.1.113883.2.9.4.3.18
				STP 2.16.840.1.113883.2.9.4.3.17 oppure un identificativo regionale
				ANA 2.16.840.1.113883.2.9.4.3.15
				Oppure tramite gli identificatori regionali generati per rappresentare l'id del paziente.
			</assert>

			<assert test="
			(
			  count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.7']) = 0 or
			  count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.3']) = 1
			) and
			(
			  count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.3']) = 0 or
			  count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.7']) = 1
			)"

			>ERRORE-10| Nel caso di Soggetti assicurati da istituzioni estere, devono essere riportati almeno due elementi di tipo 'id' contenenti:
				- 2.16.840.1.113883.2.9.4.3.7: Il numero di identificazione della Tessera TEAM (Tessera Europea di Assicurazione Malattia),
				- 2.16.840.1.113883.2.9.4.3.3: Il numero di identificazione Personale TEAM
			</assert>
			
			<assert test="(count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.2'])=0 and
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.7'])=0 and
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.3'])=0 and
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.18'])=0 and
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.4.3.15'])=0) or
			not(count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.10.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.20.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.30.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.41.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.42.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.50.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.60.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.70.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.80.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.90.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.100.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.110.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.120.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.130.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.140.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.150.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.160.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.170.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.180.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.190.4.1.1'])=1 or
			count(hl7:recordTarget/hl7:patientRole/hl7:id[@root='2.16.840.1.113883.2.9.2.200.4.1.1'])=1)"

			>ERRORE-10a| Nel caso di Stranieri Temporaneamente Presenti, l'elemento <name/>/recordTarget/patientRole/id  deve avere l'attributo @root valorizzato tramite un identificativo STP.</assert>
			
			<!--Controllo recordTarget/patientRole/addr--> 
			<let name="num_addr" value="count(hl7:recordTarget/hl7:patientRole/hl7:addr)"/>
			
			<assert test="$num_addr &gt;=1 and (count(hl7:recordTarget/hl7:patientRole/hl7:addr/hl7:country)=$num_addr and 
			count(hl7:recordTarget/hl7:patientRole/hl7:addr/hl7:city)=$num_addr and 
			count(hl7:recordTarget/hl7:patientRole/hl7:addr/hl7:streetAddressLine)=$num_addr)"
			>ERRORE-11| L'elemento <name/>/recordTarget/patientRole/addr DEVE riportare i sotto-elementi 'country', 'city' e 'streetAddressLine' </assert>
			
			<!--Controllo recordTarget/patientRole/patient/name--> 
			<let name="patient" value="hl7:recordTarget/hl7:patientRole/hl7:patient"/>
			
			<assert test="count($patient)=1"
			>ERRORE-11a| L'elemento <name/>/recordTaget/patientRole DEVE contenere l'elemento patient</assert>
			
			<assert test="count($patient)=0 or count($patient/hl7:name)=1"
			>ERRORE-12| L'elemento <name/>/recordTaget/patientRole/patient DEVE contenere l'elemento 'name'.</assert>
			
			<assert test="count($patient)=0 or (count($patient/hl7:name/hl7:given)=1 and count($patient/hl7:name/hl7:family)=1)"
			>ERRORE-13| L'elemento <name/>/recordTaget/patientRole/patient/name DEVE riportare gli elementi 'given' e 'family'.</assert>
			
			<!--Controllo recordTarget/patientRole/patient/administrativeGenderCode--> 
			<let name="genderOID" value="hl7:recordTarget/hl7:patientRole/hl7:patient/hl7:administrativeGenderCode/@codeSystem"/>
			
			<assert test="count($patient)=0 or count(hl7:recordTarget/hl7:patientRole/hl7:patient/hl7:administrativeGenderCode)=1"
			>ERRORE-14| L'elemento <name/>/recordTarget/patientRole/patient DEVE contenere l'elemento administrativeGenderCode </assert>
			
			<assert test="count($patient)=0 or $genderOID='2.16.840.1.113883.5.1'"
			>ERRORE-15| L'OID assegnato all'attributo <name/>/recordTarget/patientRole/patient/administrativeGenderCode/@codeSystem='<value-of select="$genderOID"/>' non è corretto. L'attributo DEVE essere valorizzato con il seguente OID '2.16.840.1.113883.5.1' </assert>
			
			<!--Controllo recordTarget/patientRole/patient/birthTime--> 
			<assert test="count($patient)=0 or
			count(hl7:recordTarget/hl7:patientRole/hl7:patient/hl7:birthTime)=1"
			>ERRORE-16| L'elemento <name/>/recordTaget/patientRole/patient DEVE riportare un elemento 'birthTime'. Qualora non si possa risalire al dato, è possibile valorizzare l'elemento con @nullFlavor="UNK"</assert>	
			
			
			<!--Controllo recordTarget/patientRole/patient/birthplace--> 
			<assert test="count($patient)=0 or count(hl7:recordTarget/hl7:patientRole/hl7:patient/hl7:birthplace)=1"
			>ERRORE-17| L'elemento <name/>/recordTarget/patientRole/patient DEVE contenere un elemento birthplace</assert>
			
			<!--Controllo recordTarget/patientRole/patient/birthplace/place/addr--> 
			<assert test="count(hl7:recordTarget/hl7:patientRole/hl7:patient/hl7:birthplace)=0 or 
			count(hl7:recordTarget/hl7:patientRole/hl7:patient/hl7:birthplace/hl7:place/hl7:addr/hl7:country)=1"
			>ERRORE-18| L'elemento <name/>/recordTarget/patientRole/patient/birthplace DEVE contenere un elemento place/addr/country </assert>	
			
			
			<!--CUSTODIAN-->
			
			<!--Controllo ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization-->
			<assert test="count(hl7:custodian/hl7:assignedCustodian/hl7:representedCustodianOrganization/hl7:name)=1"
			>ERRORE-19| ClinicalDocument/custodian/assignedCustodian/representedCustodianOrganization deve contenere un elemento 'name'</assert>

			<let name="num_addr_cust" value="count(hl7:custodian/hl7:assignedCustodian/hl7:representedCustodianOrganization/hl7:addr)"/>
			<let name="addr_cust" value="hl7:custodian/hl7:assignedCustodian/hl7:representedCustodianOrganization/hl7:addr"/>		
			<assert test="$num_addr_cust=0 or (count($addr_cust/hl7:country)=$num_addr_cust and
			count($addr_cust/hl7:city)=$num_addr_cust and 
			count($addr_cust/hl7:streetAddressLine)=$num_addr_cust)"
			>ERRORE-20| L'elemento <name/>/custodian/assignedCustodian/representedCustodianOrganization/addr DEVE riportare i sotto-elementi 'country','city' e 'streetAddressLine'</assert>
			
			 <!--Controllo legalAuthenticator--> 
			
			<assert test = "count(hl7:legalAuthenticator)=0 or count(hl7:legalAuthenticator/hl7:signatureCode[@code='S'])=1" 
			>ERRORE-21| L'elemento <name/>/legalAuthenticator/signatureCode deve essere valorizzato con il codice "S" </assert>
			<assert test = "count(hl7:legalAuthenticator)=0 or count(hl7:legalAuthenticator/hl7:assignedEntity/hl7:id[@root='2.16.840.1.113883.2.9.4.3.2'])=1 or	count(hl7:legalAuthenticator/hl7:assignedEntity/hl7:id[@root='2.16.840.1.113883.2.9.6.3.2'])=1"
			>ERRORE-22| L'elemento <name/>/legalAuthenticator/assignedEntity DEVE contenere almeno un elemento id e il suo attributo @root DEVE essere valorizzato con uno dei seguenti OID:
			- @root='2.16.840.1.113883.2.9.4.3.2' (CF)
			- @root='2.16.840.1.113883.2.9.6.3.2' (p.iva)</assert>
			
			<assert test = "count(hl7:legalAuthenticator/hl7:assignedEntity/hl7:assignedPerson)=0 or count(hl7:legalAuthenticator/hl7:assignedEntity/hl7:assignedPerson/hl7:name)=1"
			>ERRORE-23| L'elemento <name/>/legalAuthenticator/assignedEntity/assignedPerson DEVE contenere l'elemento 'name'.</assert>
			<assert test = "count(hl7:legalAuthenticator/hl7:assignedEntity/hl7:assignedPerson)=0 or (count(hl7:legalAuthenticator/hl7:assignedEntity/hl7:assignedPerson/hl7:name/hl7:family)=1 and 
			count(hl7:legalAuthenticator/hl7:assignedEntity/hl7:assignedPerson/hl7:name/hl7:given)=1)"
			>ERRORE-24| L'elemento <name/>/legalAuthenticator/assignedEntity/assignedPerson/name DEVE riportare gli elementi 'given' e 'family'.</assert>
			
			
			<!-- Controllo cardinalità documentationOf -->
			<assert test="count(hl7:documentationOf)=1"
			>ERRORE-25| L'elemento ClinicalDocument/documentationOf deve essere presente</assert>
			<assert test="count(hl7:documentationOf)=0 or count(hl7:documentationOf/hl7:serviceEvent/hl7:code[@code='111490-9' and @codeSystem='2.16.840.1.113883.6.1'])=1 or count(hl7:documentationOf/hl7:serviceEvent/hl7:code[@code='112074-0' and @codeSystem='2.16.840.1.113883.6.1'])=1"
			>ERRORE-26| L'elemento ClinicalDocument/documentationOf/serviceEvent/code deve essere presente e il suo elemendo code deve avere l'attributo @codeSystem valorizzato con '2.16.840.1.113883.6.1' e l'attributo @code valorizzato con uno dei seguenti valori:
			- 111490-9, con @displayName “Immunization invitation letter”;
			- 112074-0, con @displayName “Immunization reminder letter”. </assert>
			
						
		</rule>
		
		<!-- Controllo author-->
		<rule context="hl7:ClinicalDocument/hl7:author">
		
			<!--Controllo author/assignedAuthor/id-->
			<assert test="count(hl7:assignedAuthor/hl7:id[@root='2.16.840.1.113883.2.9.4.3.2'])=1 or count(hl7:assignedAuthor/hl7:id[@root='2.16.840.1.113883.2.9.6.3.2'])= 1"
			>ERRORE-27| L'elemento <name/>/assignedAuthor DEVE contenere almeno un elemento id e il suo attributo @root DEVE essere valorizzato con uno dei seguenti OID:
			- @root='2.16.840.1.113883.2.9.4.3.2' (CF)
			- @root='2.16.840.1.113883.2.9.6.3.2' (p.iva) '</assert>
			
			<!--Controllo author/assignedAuthor/assignedPerson/name-->
			<let name="name_author" value="hl7:assignedAuthor/hl7:assignedPerson"/>
			<assert test="count($name_author)=0 or count($name_author/hl7:name)=1"
			>ERRORE-28| L'elemento <name/>/assignedAuthor/assignedPerson DEVE avere l'elemento 'name' </assert>
			
			<assert test="count($name_author/hl7:name)=0 or (count($name_author/hl7:name/hl7:given)=1 and count($name_author/hl7:name/hl7:family)=1)"
			>ERRORE-29| L'elemento <name/>/assignedAuthor/assignedPerson/name DEVE avere gli elementi 'given' e 'family'.</assert>
			
		</rule>
		
		
<!--____________________________________________________CONTROLLI GENERICI_________________________________________________________________-->
	
		<!--Controllo use Telecom-->
		<rule context="//hl7:telecom">
			<assert test="(count(@use)=1)"
			>ERRORE-30| L’elemento 'telecom' DEVE contenere l'attributo @use </assert>
		</rule>	
		<rule context="//*[contains(local-name(), 'Organization')][hl7:telecom]">
			<assert test="not(hl7:telecom/@use='H' or hl7:telecom/@use='HP' or hl7:telecom/@use='HV')"
			>ERRORE-30a| L'elemento telecom di un'organizzazione non può essere di tipo Home, ovvero l'attributo @use deve essere diverso da: H | HP | HV.
			</assert>
		</rule>
		
		<rule context="//hl7:id">
			<!--@root ed @extension obbligatori e non vuoti su tutti gli id -->
			<assert test="normalize-space(@root) != '' and normalize-space(@extension) != ''">
			ERRORE-31| L'elemento 'id' DEVE avere valorizzati gli attributi @root ed @extension.</assert>

			<!--formato del codice fiscale -->
			<let name="CF" value="@extension"/>
			<assert test="not(@root='2.16.840.1.113883.2.9.4.3.2') or (matches(@extension, '[A-Z0-9]{16}') and string-length($CF)=16)">
			ERRORE-31a| Il codice fiscale '<value-of select="$CF"/>' del cittadino e/o operatore deve essere costituito da 16 cifre [A-Z0-9]{16}</assert>

		</rule>
	
		<!--Controllo sugli attributi di observation-->
		<rule context="//hl7:observation">
			<let name="moodCd" value="@moodCode"/>
			<assert test="count(@classCode)=0 or @classCode='OBS'"
			>ERRORE-32| L'attributo "@classCode" dell'elemento "observation" deve essere valorizzato con "OBS" </assert>
			
			<assert test="$moodCd='EVN'"
			>ERRORE-33| L'attributo "@moodCode" dell'elemento "observation" deve essere valorizzato con "EVN" </assert>
		</rule>

		<!--Verifica che i codici ActStatusActiveCompletedAborteSuspended utilizzati siano corretti-->
        <rule context="//hl7:statusCode">
            <let name="val_status" value="@code"/>
            <assert test="$val_status='active' or  $val_status='completed' or $val_status='aborted' or $val_status='suspended'"
            >Errore 34| Codice ActStatus '<value-of select="$val_status"/>' errato! L'attributo @code deve essere valorizzato con "active", "completed", "aborted", "suspended".
            </assert>
        </rule>

		<rule context="//hl7:name[contains(local-name(..), 'Organization') or (parent::hl7:location)]">
			<assert test="count(hl7:delimiter)=0 and count(hl7:prefix)=0 and count(hl7:suffix)=0"
			>ERRORE-35| L’elemento 'name' di un'organizzazione non deve contenere i sotto elementi 'delimiter', 'prefix', 'suffix'.</assert>
		</rule>

		<rule context="//hl7:name">
			<assert test="count(hl7:delimiter)=0"
			>ERRORE-36| L’elemento 'name' del soggetto non deve contenere il sotto-elemento 'delimiter'.</assert>
		</rule>

		<!--effectiveTime-->
		<rule context="//hl7:effectiveTime[@value] | //hl7:effectiveTime/hl7:low[@value] | //hl7:effectiveTime/hl7:high[@value]">

			<assert test="not(self::hl7:high) or ../hl7:low">
				ERRORE-37| Non è consentito valorizzare effectiveTime/high/@value senza valorizzare effectiveTime/low.
			</assert>
			
			<assert test="not(self::hl7:high) or not(../hl7:low/@value) or number(substring(@value,1,14)) &gt; number(substring(../hl7:low/@value,1,14))">
				ERRORE-37a| Il valore dell'elemento effectiveTime/high: '<value-of select="@value"/>' deve essere successivo a quello di effectiveTime/low: '<value-of select="../hl7:low/@value"/>'.</assert>

		</rule>
		<!--time-->
		<rule context="//hl7:time[@value] | //hl7:time/hl7:low[@value] | //hl7:time/hl7:high[@value]">

			<assert test="not(self::hl7:high) or ../hl7:low">
			ERRORE-37b| Non è consentito valorizzare time/high/@value senza la presenza di time/low.</assert>

			<assert test="not(self::hl7:high) or not(../hl7:low/@value) or number(substring(@value,1,14)) &gt; number(substring(../hl7:low/@value,1,14))">
			ERRORE-37c| Il valore dell'elemento time/high: '<value-of select="@value"/>' deve essere successivo a quello di time/low: '<value-of select="../hl7:low/@value"/>'.</assert>

		</rule>

		<rule context="//*[contains(local-name(), 'Organization')]/hl7:addr[@use='H' or @use='HP' or @use='HV']">
			<assert test="false()"
			>ERRORE-38| L'indirizzo di un'organizzazione non può essere di tipo Home, ovvero l'attributo @use DEVE essere diverso da: H | HP | HV.
			</assert>
		</rule>

		<rule context="//hl7:originalText[hl7:reference]">
			<assert test="string(hl7:reference/@value)"
			>ERRORE-39| L'elemento originalText/reference/@value DEVE essere valorizzato.</assert>
		</rule>
		
	<!-- Controllo presenza attributi code e codeSystem -->
		<rule context="//hl7:code | //hl7:value[@codeSystem]">

   
			<assert test="(count(@code)!=0 and count(@codeSystem)!=0) or (count(@nullFlavor)!=0)"
			>ERRORE-40| L'elemento 'code' deve avere gli attributi @code e @codeSystem valorizzati, altrimenti deve avere l'attributo @nullFlavor.</assert>

			<!-- Warning ICD-9-CM -->
			<report test="@codeSystem = '2.16.840.1.113883.6.103'">
				Warning:ICD9CM | Nella sezione '<value-of select="ancestor::hl7:section[1]/hl7:code/@code"/>, <value-of select="ancestor::hl7:section[1]/hl7:code/@displayName"/>, un elemento <name/> al suo interno utilizza il codeSystem ICD-9-CM '2.16.840.1.113883.6.103'.
			</report>

			<!-- Controllo formato OID del codeSystem -->
			<let name="CS" value="string(@codeSystem)"/>
			<let name="oidValido" value="matches($CS, '^([01]\.([0-9]|[1-2][0-9]|3[0-9])|2\.(0|[1-9][0-9]*))(\.(0|[1-9][0-9]*))*$')"/>

			<assert test="not(@codeSystem) or $oidValido">
				ERRORE-40a | L'attributo @codeSystem non rispetta il formato previsto.
			</assert>

		</rule>
		
		<rule context="//hl7:id">
			<assert test="@root and @extension"
			>ERRORE-41| L'elemento 'id' deve contenere gli attributi @root ed @extension valorizzati.</assert>
		</rule>

		<rule context="//hl7:addr">
			<!-- ERRORE-42: country, city, streetAddressLine obbligatori, tranne che in birthplace -->
			<assert test="ancestor::hl7:birthplace or (count(hl7:country)=1 and count(hl7:city)=1 and count(hl7:streetAddressLine)=1)">
			ERRORE-42| L'elemento <name/> addr DEVE avere valorizzati gli elementi 'country', 'city', 'streetAddressLine'.</assert>
 
				<!-- ERRORE-43: @use obbligatorio, tranne che in place e scopingOrganization -->
			<assert test="parent::hl7:place or parent::hl7:scopingOrganization or @use">
			ERRORE-43| L'elemento 'addr' deve avere l'attributo @use valorizzato.</assert>
 
				<!-- ERRORE-44: nessun sottoelemento con nullFlavor, su tutti gli addr -->
			<assert test="count(hl7:*[@nullFlavor]) = 0">
			ERRORE-44| L'elemento addr non deve contenere sottoelementi valorizzati con nullFlavor. Elementi non conformi: <value-of select="count(hl7:*[@nullFlavor])"/>.</assert>
 
		</rule>
<!--__________________________________________________BODY__________________________________________________________________________-->

		<rule context="hl7:ClinicalDocument/hl7:component/hl7:structuredBody">
		<!--1-->
		<!--Lett VACCINAZIONE-->
		
			<!-- Controlli della sezione Lettera Vaccinazione -->
			<assert test="count(hl7:component/hl7:section[hl7:code[@code='112069-0']]/hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944'])=1 and count(hl7:component/hl7:section[hl7:code[@code='112069-0']]/hl7:templateId)=1">
			ERRORE-b1| Sezione Lettera Vaccinazione: la sezione DEVE essere presente con un unico templateId/@root valorizzato con il seguente OID '2.16.840.1.113883.3.1937.777.63.10.944'.</assert>
			
			<assert test="count(hl7:component/hl7:section/hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944'])=0 or count(hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944']]/hl7:code[@code='112069-0' and @codeSystem='2.16.840.1.113883.6.1'])=1"
			>ERRORE-b2| Sezione Lettera Vaccinazione: la sezione DEVE contenere un elemento code. Tale elemento deve essere valorizzato con l'attributo @codeSystem pari al seguente OID '2.16.840.1.113883.6.1' e con l'attributo @code pari a '112069-0'(Immunization invitation letter). </assert>
			
			<assert test="count(hl7:component/hl7:section/hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944'])=0 or count(hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944']]/hl7:text)=1"
			>ERRORE-b3| Sezione Lettera Vaccinazione: la sezione DEVE contenere un elemento text. </assert>

			<assert test="
			  count(hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944']]/hl7:entry/hl7:encounter)=0
			  or
			  count(hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944']]/hl7:entry/hl7:encounter[@moodCode='APT' or @moodCode='RQO'])=1">
			  ERRORE-b4| Sezione Lettera Vaccinazione: l'elemento encounter è utilizzato per descrivere un invito, già programmato o da programmare tra l’assistito e la struttura sanitaria. Può assumere due valori:
			  - Con data e ora già fissate, l’attributo @moodCode DEVE essere valorizzato con "APT"
			  - Se non è presente data e ora l'attributo @moodCode DEVE essere valorizzato con "RQO"
			</assert>
			
			
			<assert test="
			  count(hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944']]/hl7:entry/hl7:encounter)=0
			  or count(hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944']]/hl7:entry/hl7:encounter/hl7:effectiveTime[@value or @nullFlavor='UNK'])=1">
			  ERRORE-b4a| Sezione Lettera Vaccinazione: l'elemento encounter DEVE contenere un elemento effectiveTime. Se l'incontro non è ancora avvenuto e la data non è nota o non disponibile, è possibile valorizzarlo con @nullFlavor='UNK'.
			</assert>
			
			<assert test="
			  count(hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944']]/hl7:entry/hl7:encounter/hl7:entryRelationship)=0
			  or count(hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944']]/hl7:entry/hl7:encounter/hl7:entryRelationship/hl7:observation/hl7:code[@code='ASSERTION'][@codeSystem='2.16.840.1.113883.5.4'])=1">
			  ERRORE-b5| Sezione Lettera Vaccinazione: l'elemento encounter deve contentenere all'interno l'elemento code con gli attributi valorizzati nel seguente modo: 
			  @code valorizzato con 'ASSERTION'
			  @codeSystems valorizzato con il seguente OID "2.16.840.1.113883.5.4"
			</assert>
	
			<assert test="count(hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944']]/hl7:entry/hl7:act[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.945']])>=1"  
			>ERRORE-b5a| Sezione Lettera Vaccinazione: la sezione DEVE contenere almeno un elemento di tipo 'entry' con templateId/@root valorizzato con il seguente OID '2.16.840.1.113883.3.1937.777.63.10.945'.</assert>
			
			
			<!--2-->
			<!-- Controlli della sezione riferimento ad invito precedente -->
			<assert test="count(hl7:component/hl7:section[hl7:code[@code='55107-7']])=0 or (count(hl7:component/hl7:section[hl7:code[@code='55107-7']]/hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.680'])=1 and count(hl7:component/hl7:section[hl7:code[@code='55107-7']]/hl7:templateId)=1)"
			>ERRORE-b6| Sezione Riferimento a invito precedente: La sezione, se presente, deve contenere un unico elemento templateId con l' attributo @root valorizzato con il seguente OID '2.16.840.1.113883.3.1937.777.63.10.680'.</assert>
			
>
			
			<assert test="count(hl7:component/hl7:section[hl7:code[@code='55107-7']])=0 or count(hl7:component/hl7:section[hl7:code[@code='55107-7']]/hl7:entry)>=1"
			>ERRORE-b8| Sezione Riferimento a invito precedente: La sezione, se presente, deve contenere almeno un elemento di tipo entry.</assert>		
		</rule>
			
		<!--1-->
		<!-- Controlli sull'entry Malattia per cui si effettua la Vaccinazione_Lett_Vacc -->
		<rule context="hl7:ClinicalDocument/hl7:component/hl7:structuredBody/hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944']]/hl7:entry/hl7:act[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.945']]">
			<assert test="count(hl7:code[@code='112072-4' and @codeSystem='2.16.840.1.113883.6.1'])=1"
			>ERRORE-b9| Sezione Lettera Vaccinazione: All'interno della entry/act (Malattia) DEVE essere presente un elemento code, valorizzato con l'attributo @codeSystem pari al seguente OID '2.16.840.1.113883.6.1' e con l'attributo @code pari a '112072-4'(Immunization letter). </assert>
			
			<assert test="count(hl7:text)=1"
			>ERRORE-b10|Sezione Lettera Vaccinazione: All'interno della entry/act (Malattia) l'elemento text DEVE essere presente.</assert>
			
			<assert test="count(hl7:entryRelationship)>=1"
			>ERRORE-b11| Sezione Lettera Vaccinazione: All'interno della entry/act (Malattia) DEVE essere presente almeno una entryRelationship.</assert>
			
			<assert test="count(hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.945'])=1 and count(hl7:templateId)=1"
			>ERRORE-b11a| Sezione Lettera Vaccinazione: All'interno della entry/act (Malattia) DEVE essere presente un unico templateId con @root='2.16.840.1.113883.3.1937.777.63.10.945'.</assert>
			
			
		</rule>
		
		<!-- Controlli sull'entryRelationship Lett_Vacc - Malattia  -->
		<rule context="hl7:ClinicalDocument/hl7:component/hl7:structuredBody/hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.944']]/hl7:entry/hl7:act[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.945']]/hl7:entryRelationship">
			<assert test="@typeCode='RSON'"
			>ERRORE-b12| Sezione Lettera Vaccinazione: All'interno dell'elemento entry/act/templateId[@root='2.16.840.1.113883.3.1937.777.63.10.945']/<name/> l'attributo @typeCode DEVE essere valorizzato con il valore "RSON"</assert>
			
			<assert test="@inversionInd='false'"
			>ERRORE-b13|Sezione Lettera Vaccinazione: All'interno dell'elemento entry/act/templateId[@root='2.16.840.1.113883.3.1937.777.63.10.945']/<name/> l'attributo @inversionInd DEVE essere valorizzato con il valore "false"</assert>
			
			<assert test="count(hl7:observation/hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.675'])=1 and count(hl7:observation/hl7:templateId)=1"
			>ERRORE-b14|Sezione Lettera Vaccinazione: All'interno dell'elemento entry/act/templateId[@root='2.16.840.1.113883.3.1937.777.63.10.945']/<name/> DEVE essere presente una observation con templateId con @root valorizzato con il seguente OID "2.16.840.1.113883.3.1937.777.63.10.675"</assert>		
		
			<assert test="count(hl7:observation[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.675']])=0 or count(hl7:observation/hl7:code[@code='75323-6' and @codeSystem='2.16.840.1.113883.6.1'])=1"
			>ERRORE-b15|Sezione Lettera Vaccinazione: All'interno della <name/>/observation/templateId[@root='2.16.840.1.113883.3.1937.777.63.10.675'] l'elemento code DEVE essre valorizzato con '75323-6' e deve avere un @codeSystem valorizzato con il seguente OID '2.16.840.1.113883.6.1'.</assert>
			
			<assert test="count(hl7:observation[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.675']])=0 or count(hl7:observation/hl7:value[@xsi:type='CD'])=1"
			>ERRORE-b16|Sezione Lettera Vaccinazione: All'interno della <name/>/observation/templateId[@root='2.16.840.1.113883.3.1937.777.63.10.675'] l'elemento value DEVE essere di tipo @xsi:type='CD'</assert>
			
			<assert test="count(hl7:observation[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.675']])=0 or count(hl7:observation/hl7:value[@codeSystem='2.16.840.1.113883.6.103' or @codeSystem='2.16.840.1.113883.6.3'])=1" 
			>ERRORE-b17|Sezione Lettera Vaccinazione: All'interno della entryRelationship l'elemento value DEVE avere un @codeSystem valorizzato con il seguente OID '2.16.840.1.113883.6.103'(ICD-9-CM) o '2.16.840.1.113883.6.3' (ICD-10-IM/CIPI)</assert>
		
			<!-- entryRelationship Numero Dose -->
			<assert test="count(hl7:observation[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.675']]/hl7:entryRelationship)=0 or count(hl7:observation[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.675']]/hl7:entryRelationship[@typeCode='RSON'])=1" 
			>ERRORE-b18|Sezione Lettera Vaccinazione: All'interno dell'entryRelationship (Numero Dose) l'attributo @typeCode  DEVE essere valorizzato con il valore "RSON".</assert>
			
			<assert test="count(hl7:observation[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.675']]/hl7:entryRelationship)=0 or count(hl7:observation[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.675']]/hl7:entryRelationship[@inversionInd='false'])=1" 
			>ERRORE-b19|Sezione Lettera Vaccinazione: All'interno dell'entryRelationship (Numero Dose) l'attributo @inversionInd DEVE essere valorizzato con il valore "false"</assert>
			
			<!-- entryRelationship/observation Numero Dose -->
			<assert test="count(hl7:observation/hl7:entryRelationship)=0 or count(hl7:observation/hl7:entryRelationship/hl7:observation/hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.672'])=1  and count(hl7:observation/hl7:entryRelationship/hl7:observation/hl7:templateId)=1" 
			>ERRORE-b20|Sezione Lettera Vaccinazione: All'interno dell'entryRelationship/observation (Numero Dose) l'elemento templateId DEVE avere l'attributo @root valorizzato con il seguente OID "2.16.840.1.113883.3.1937.777.63.10.672"</assert>
			
			<assert test="count(hl7:observation/hl7:entryRelationship/hl7:observation[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.672']])=0 or count(hl7:observation/hl7:entryRelationship/hl7:observation[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.672']]/hl7:code[@code='30973-2' and @codeSystem='2.16.840.1.113883.6.1'])=1 " 
			>ERRORE-b21|Sezione Lettera Vaccinazione: All'interno dell'entryRelationship/observation (Numero Dose) l'elemento code DEVE avere l'attributo @code valorizzato con il codice "30973-2" e @codeSystem valorizzato con il seguente OID "2.16.840.1.113883.6.1"</assert>
			
			<assert test="count(hl7:observation/hl7:entryRelationship/hl7:observation[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.672']])=0 or count(hl7:observation/hl7:entryRelationship/hl7:observation[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.672']]/hl7:value[@xsi:type='INT'])=1 " 
			>ERRORE-b22|Sezione Lettera Vaccinazione: All'interno dell'entryRelationship/observation (Numero Dose) l'elemento value DEVE avere l'attributo @xsi:type valorizzato con "INT"</assert>	
		</rule>		
			
		
			<!--2-->
		<!--Controllo sui codici delle sezioni-->
		<rule context="hl7:ClinicalDocument/hl7:component/hl7:structuredBody/hl7:component/hl7:section[hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.680']]">
			<let name="codice" value="hl7:code/@code"/>
			<assert test="count(hl7:code[@code='55107-7'][@codeSystem='2.16.840.1.113883.6.1'])=1"
			>ERRORE-b23| Il codice '<value-of select="$codice"/>' non è corretto. La sezione deve essere valorizzata con il seguente codice:
			@code=55107-7	Sezione Riferimento a invito precedente
			@codeSystem=2.16.840.1.113883.6.1 LOINC
			</assert>
		</rule>
	
		
		<!-- Controlli Act riferimento a invito precedente-->
		
		<rule context="hl7:ClinicalDocument/hl7:component/hl7:structuredBody/hl7:component/hl7:section[hl7:code[@code='55107-7']]/hl7:entry/hl7:act">
			<let name="codice" value="hl7:code/@code"/>
			<assert test="count(hl7:code[@code='55107-7'][@codeSystem='2.16.840.1.113883.6.1'])=1"
			>ERRORE-b24| Il codice '<value-of select="$codice"/>' non è corretto. L'entry/act deve essere valorizzata con il seguente codice:
			@code=55107-7	Sezione Riferimento a invito precedente
			@codeSystem=2.16.840.1.113883.6.1 LOINC</assert>
			<assert test="count(hl7:reference)=1"
			>ERRORE-b25|Sezione Riferimento a invito precedente: All'interno della entry/act l'elemento reference DEVE essere presente</assert>
			<assert test="count(hl7:reference/hl7:externalDocument/hl7:id)=1"
			>ERRORE-b26|Sezione Riferimento a invito precedente: All'interno della entry/act/reference/externalDocument l'elemento id DEVE essere presente</assert>		
			<assert test="count(hl7:templateId)=0 or (count(hl7:templateId[@root='2.16.840.1.113883.3.1937.777.63.10.679'])=1 and count(hl7:templateId)=1)"
			>ERRORE-b27|Sezione Riferimento a invito precedente: Sezione Riferimento a lettera invito precedente: La sezione, se presente, deve contenere al più un elemento templateId con l' attributo @root valorizzato con il seguente OID '2.16.840.1.113883.3.1937.777.63.10.679'.</assert>
		</rule>					
	</pattern>
</schema>