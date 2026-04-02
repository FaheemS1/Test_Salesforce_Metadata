<?xml version="1.0" encoding="UTF-8"?>
<CustomMetadata xmlns="http://soap.sforce.com/2006/04/metadata" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema">
    <label>REQ-MMSE-010</label>
    <protected>false</protected>
    <values>
        <field>Requirement_ID__c</field>
        <value xsi:type="xsd:string">REQ-MMSE-010</value>
    </values>
    <values>
        <field>Requirement_Description__c</field>
        <value xsi:type="xsd:string">System SHALL automatically compare each new MMSE total score with the most recent previous score and trigger an alert when the score decreases by 4 or more points.</value>
    </values>
    <values>
        <field>Metadata_Component__c</field>
        <value xsi:type="xsd:string">MMSE_Total_Score_Alert__c</value>
    </values>
    <values>
        <field>Component_Type__c</field>
        <value xsi:type="xsd:string">CustomField</value>
    </values>
    <values>
        <field>Validation_Rule__c</field>
        <value xsi:type="xsd:string">MMSE_Score_Decrease_Alert_Rule</value>
    </values>
    <values>
        <field>Test_Case_ID__c</field>
        <value xsi:type="xsd:string">TC-02</value>
    </values>
    <values>
        <field>Deployment_Version__c</field>
        <value xsi:type="xsd:string">v1.0.0</value>
    </values>
    <values>
        <field>Verification_Status__c</field>
        <value xsi:type="xsd:string">Pending</value>
    </values>
    <values>
        <field>Validation_Status__c</field>
        <value xsi:type="xsd:string">Pending</value>
    </values>
</CustomMetadata>
