<?xml version="1.0" encoding="utf-8"?>
<Workflow>
	<rules>
		<active>true</active>
		<actions>
			<name>sfcma__PopulateLicenseAccountName</name>
			<type>FieldUpdate</type>
		</actions>
		<actions>
			<name>sfcma__Populate_Customer_Account_Name</name>
			<type>FieldUpdate</type>
		</actions>
		<formula>AND(ISCHANGED(sfcma__License__c), NOT(ISNULL(sfcma__License__c)))</formula>
		<fullName>sfcma__Populate License Fields</fullName>
		<triggerType>onAllChanges</triggerType>
	</rules>
	<_xmlns>http://soap.sforce.com/2006/04/metadata</_xmlns>
	<alerts>
		<fullName>sfcma__BillingReminder_Customer_Notification</fullName>
		<template>sfcma__notifications/sfcma__AutoRenewal_Customer_Notification</template>
		<protected>false</protected>
		<recipients>
			<type>email</type>
			<field>sfcma__Email__c</field>
		</recipients>
		<senderType>CurrentUser</senderType>
		<description>Billing Reminder Customer Notification</description>
	</alerts>
	<alerts>
		<fullName>sfcma__CancellationProcessed_Customer_Notification</fullName>
		<template>sfcma__notifications/sfcma__Cancel_Confirm_Customer_Notification</template>
		<protected>false</protected>
		<recipients>
			<type>email</type>
			<field>sfcma__Email__c</field>
		</recipients>
		<senderType>CurrentUser</senderType>
		<description>Cancellation Processed Customer Notification</description>
	</alerts>
	<alerts>
		<fullName>sfcma__CancellationRefund_Customer_Notification</fullName>
		<template>sfcma__notifications/sfcma__Refund_Customer_Notification</template>
		<protected>false</protected>
		<recipients>
			<type>email</type>
			<field>sfcma__Email__c</field>
		</recipients>
		<senderType>CurrentUser</senderType>
		<description>Cancellation Refund Customer Notification</description>
	</alerts>
	<alerts>
		<fullName>sfcma__FreeTrialEnding_Customer_Notification</fullName>
		<template>sfcma__notifications/sfcma__FreeTrialEnding_Customer_Notification</template>
		<protected>false</protected>
		<recipients>
			<type>email</type>
			<field>sfcma__Email__c</field>
		</recipients>
		<senderType>CurrentUser</senderType>
		<description>Free Trial Ending Customer Notification</description>
	</alerts>
	<alerts>
		<fullName>sfcma__FreeTrialEnding_Partner_Notification</fullName>
		<template>sfcma__notifications/sfcma__FreeTrialEnding_Partner_Notification</template>
		<protected>false</protected>
		<recipients>
			<type>email</type>
			<field>sfcma__Email__c</field>
		</recipients>
		<senderType>CurrentUser</senderType>
		<description>Free Trial Ending Partner Notification</description>
	</alerts>
	<alerts>
		<fullName>sfcma__FreeTrialSignup_Customer_Notification</fullName>
		<template>sfcma__notifications/sfcma__Free_Trial_Sign_up_Customer_Notification</template>
		<protected>false</protected>
		<recipients>
			<type>email</type>
			<field>sfcma__Email__c</field>
		</recipients>
		<senderType>CurrentUser</senderType>
		<description>Free Trial Signup Customer Notification</description>
	</alerts>
	<alerts>
		<fullName>sfcma__LicenseCountChanged_Customer_Notification</fullName>
		<template>sfcma__notifications/sfcma__License_Changes_Customer_Notification</template>
		<protected>false</protected>
		<recipients>
			<type>email</type>
			<field>sfcma__Email__c</field>
		</recipients>
		<senderType>CurrentUser</senderType>
		<description>License Count Changed Customer Notification</description>
	</alerts>
	<alerts>
		<fullName>sfcma__PaymentDeclined_Customer_Notification</fullName>
		<template>sfcma__notifications/sfcma__Payment_Declined_Customer_Notification</template>
		<protected>false</protected>
		<recipients>
			<type>email</type>
			<field>sfcma__Email__c</field>
		</recipients>
		<senderType>CurrentUser</senderType>
		<description>Payment Declined Customer Notification</description>
	</alerts>
	<alerts>
		<fullName>sfcma__PaymentProcessed_Customer_Notification</fullName>
		<template>sfcma__notifications/sfcma__Payment_Confirm_Customer_Notification</template>
		<protected>false</protected>
		<recipients>
			<type>email</type>
			<field>sfcma__Email__c</field>
		</recipients>
		<senderType>CurrentUser</senderType>
		<description>Payment Processed Customer Notification</description>
	</alerts>
	<alerts>
		<fullName>sfcma__PurchaseConfirmation_Customer_Notification</fullName>
		<template>sfcma__notifications/sfcma__Purchase_Confirm_Customer_Notification</template>
		<protected>false</protected>
		<recipients>
			<type>email</type>
			<field>sfcma__Email__c</field>
		</recipients>
		<senderType>CurrentUser</senderType>
		<description>Purchase Confirmation Customer Notification</description>
	</alerts>
	<fieldUpdates>
		<name>Populate License Account Name</name>
		<field>sfcma__LicenseAccountName__c</field>
		<formula>sfcma__License__r.sfLma__Lead__r.Company</formula>
		<fullName>sfcma__PopulateLicenseAccountName</fullName>
		<operation>Formula</operation>
		<protected>true</protected>
		<description>Populate the License Account Name on the License's subscription.</description>
		<notifyAssignee>false</notifyAssignee>
		<reevaluateOnChange>true</reevaluateOnChange>
	</fieldUpdates>
	<fieldUpdates>
		<name>Populate Customer Account Name</name>
		<field>sfcma__Customer__c</field>
		<formula>sfcma__License__r.sfLma__Lead__r.Company</formula>
		<fullName>sfcma__Populate_Customer_Account_Name</fullName>
		<operation>Formula</operation>
		<protected>true</protected>
		<targetObject>sfcma__Customer__c</targetObject>
		<notifyAssignee>false</notifyAssignee>
		<reevaluateOnChange>false</reevaluateOnChange>
	</fieldUpdates>
</Workflow>