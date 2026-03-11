<?xml version="1.0" encoding="utf-8"?>
<Workflow>
	<rules>
		<active>true</active>
		<actions>
			<name>CHANNEL_ORDERS__New_Service_Order_Must_be_Draft_Status</name>
			<type>FieldUpdate</type>
		</actions>
		<fullName>CHANNEL_ORDERS__New Service Order - Must be Draft Status</fullName>
		<triggerType>onCreateOnly</triggerType>
		<criteriaItems>
			<field>CHANNEL_ORDERS__Service_Order__c.CHANNEL_ORDERS__Service_Order_Status__c</field>
			<value>Draft</value>
			<operation>notEqual</operation>
		</criteriaItems>
	</rules>
	<rules>
		<active>true</active>
		<actions>
			<name>CHANNEL_ORDERS__Date_Order_Received_by_SFDC</name>
			<type>FieldUpdate</type>
		</actions>
		<formula>and(ischanged( CHANNEL_ORDERS__Service_Order_Status__c ), ispickval(CHANNEL_ORDERS__Service_Order_Status__c,"Received"))</formula>
		<fullName>CHANNEL_ORDERS__Service Order Date Received</fullName>
		<triggerType>onAllChanges</triggerType>
	</rules>
	<_xmlns>http://soap.sforce.com/2006/04/metadata</_xmlns>
	<fieldUpdates>
		<name>Date Order Received by SFDC</name>
		<field>CHANNEL_ORDERS__Date_Service_Order_Received_by_SFDC__c</field>
		<formula>NOW()</formula>
		<fullName>CHANNEL_ORDERS__Date_Order_Received_by_SFDC</fullName>
		<operation>Formula</operation>
		<protected>false</protected>
		<notifyAssignee>false</notifyAssignee>
		<reevaluateOnChange>false</reevaluateOnChange>
	</fieldUpdates>
	<fieldUpdates>
		<name>New Service Order - Must be Draft Status</name>
		<field>CHANNEL_ORDERS__Service_Order_Status__c</field>
		<fullName>CHANNEL_ORDERS__New_Service_Order_Must_be_Draft_Status</fullName>
		<operation>Literal</operation>
		<protected>false</protected>
		<literalValue>Draft</literalValue>
		<notifyAssignee>false</notifyAssignee>
		<reevaluateOnChange>false</reevaluateOnChange>
	</fieldUpdates>
</Workflow>