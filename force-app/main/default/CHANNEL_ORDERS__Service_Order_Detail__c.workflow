<?xml version="1.0" encoding="utf-8"?>
<Workflow>
	<rules>
		<active>true</active>
		<actions>
			<name>CHANNEL_ORDERS__Populate_Fixed_Price</name>
			<type>FieldUpdate</type>
		</actions>
		<actions>
			<name>CHANNEL_ORDERS__Populate_Pricing_Type</name>
			<type>FieldUpdate</type>
		</actions>
		<formula>(ISPICKVAL(CHANNEL_ORDERS__Product_Name__r.CHANNEL_ORDERS__Pricing_Type__c, "FIXED"))</formula>
		<fullName>CHANNEL_ORDERS__Populate Pricing fields</fullName>
		<triggerType>onCreateOnly</triggerType>
	</rules>
	<_xmlns>http://soap.sforce.com/2006/04/metadata</_xmlns>
	<fieldUpdates>
		<name>Populate Fixed Price</name>
		<field>CHANNEL_ORDERS__pc_Fixed_Price__c</field>
		<formula>CHANNEL_ORDERS__Product_Name__r.CHANNEL_ORDERS__Fixed_Price__c</formula>
		<fullName>CHANNEL_ORDERS__Populate_Fixed_Price</fullName>
		<operation>Formula</operation>
		<protected>false</protected>
		<notifyAssignee>false</notifyAssignee>
		<reevaluateOnChange>false</reevaluateOnChange>
	</fieldUpdates>
	<fieldUpdates>
		<name>Populate Pricing Type</name>
		<field>CHANNEL_ORDERS__pc_Pricing_Type__c</field>
		<fullName>CHANNEL_ORDERS__Populate_Pricing_Type</fullName>
		<operation>Literal</operation>
		<protected>false</protected>
		<literalValue>FIXED</literalValue>
		<notifyAssignee>false</notifyAssignee>
		<reevaluateOnChange>false</reevaluateOnChange>
	</fieldUpdates>
</Workflow>