<?xml version="1.0" encoding="utf-8"?>
<Workflow>
	<rules>
		<active>true</active>
		<actions>
			<name>CHANNEL_ORDERS__Partner_Contract_Term_External_ID</name>
			<type>FieldUpdate</type>
		</actions>
		<formula>Or(Isnew(),Ischanged( Name ))</formula>
		<fullName>CHANNEL_ORDERS__Partner Contract Term External ID</fullName>
		<triggerType>onAllChanges</triggerType>
	</rules>
	<_xmlns>http://soap.sforce.com/2006/04/metadata</_xmlns>
	<fieldUpdates>
		<name>Partner Contract Term External ID</name>
		<field>CHANNEL_ORDERS__Partner_Contract_Term_External_ID__c</field>
		<formula>Name</formula>
		<fullName>CHANNEL_ORDERS__Partner_Contract_Term_External_ID</fullName>
		<operation>Formula</operation>
		<protected>false</protected>
		<notifyAssignee>false</notifyAssignee>
		<reevaluateOnChange>false</reevaluateOnChange>
	</fieldUpdates>
</Workflow>