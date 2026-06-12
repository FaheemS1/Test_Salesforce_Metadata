'use strict';

var bootstrap = {};

bootstrap.loadUserSettings = function () {

    Visualforce.remoting.Manager.invokeAction(RemoteActions.getUserSettings, function (settings, ev) {

        if (ev.status) {
            setSplashScreenTabDone('loading-user-setttings');

            bootstrap.loadedUserSettings = JSON.parse(settings.userSettings);
            angular.bootstrap(document.getElementById("serviceExpertApp"), ['serviceExpert']);

            if (!settings.isUserSettingsExist) {
                $('#loading-timephased').remove();
                $('#loading-finishing').remove();
            }
        } else {
            bootstrap.handleError(ev);
        }
    }, { buffer: false, escape: false, timeout: 120000 });
};

bootstrap.Start = function () {
    bootstrap.UpdatePermissionSets();
};

bootstrap.UpdatePermissionSets = function () {
    Visualforce.remoting.Manager.invokeAction(RemoteActions.updatePermissionSets, function (res, ev) {

        if (!res) {
            setSplashScreenTabDone('loading-permissions');
            bootstrap.loadUserSettings();
        } else {
            try {
                handleTabSettingAndRecordTypesPermissions(res).then(function () {
                    setSplashScreenTabDone('loading-permissions');
                    bootstrap.loadUserSettings();
                });
            } catch (err) {
                console.log(err);
                bootstrap.loadUserSettings();
            }
        }
    });
};

setSplashScreenTabDone.doneElements = {};

function setSplashScreenTabDone(id) {

    if (setSplashScreenTabDone.doneElements[id]) {
        return;
    }

    var taskElement = $('#' + id);

    if (taskElement) {
        taskElement.addClass('loading-task-done');
        setSplashScreenTabDone.doneElements[id] = true;
    }
}

function handleTabSettingAndRecordTypesPermissions(res) {

    return new Promise(function (resolve, reject) {

        var objIntegration = void 0;
        var objAdmin = JSON.parse(res['Admin'].replace(/&quot;/g, '"')),
            objAgent = JSON.parse(res['Agent'].replace(/&quot;/g, '"')),
            objGuest = JSON.parse(res['Guest'].replace(/&quot;/g, '"')),
            objCommunity = JSON.parse(res['Community'].replace(/&quot;/g, '"')),
            objCommunityDispatcher = JSON.parse(res['CommunityDispatcher'].replace(/&quot;/g, '"')),
            objDispatcher = JSON.parse(res['Dispatcher'].replace(/&quot;/g, '"')),
            objResource = JSON.parse(res['Resource'].replace(/&quot;/g, '"'));

        if (res['Integration']) {
            objIntegration = JSON.parse(res['Integration'].replace(/&quot;/g, '"'));
        }

        var promises = [createTabAndRecordTypePermission('FSL_Admin', 'Field Service Admin', objAdmin.tabSettings, objAdmin.recordTypeVisibilities, objAdmin.apexClasses), createTabAndRecordTypePermission('FSL_Agent', 'Field Service Agent', objAgent.tabSettings, objAgent.recordTypeVisibilities, objAgent.apexClasses), createTabAndRecordTypePermission('FSL_Dispatcher', 'Field Service Dispatcher', objDispatcher.tabSettings, objDispatcher.recordTypeVisibilities, objDispatcher.apexClasses), createTabAndRecordTypePermission('FSL_Community_Self_Service', 'Field Service Self Service', objCommunity.tabSettings, objCommunity.recordTypeVisibilities, objCommunity.apexClasses), createTabAndRecordTypePermission('FSL_Guest_User', 'Field Service Guest User', objGuest.tabSettings, objGuest.recordTypeVisibilities, objGuest.apexClasses), createTabAndRecordTypePermission('FSL_Community_Dispatcher', 'Field Service Community Dispatcher', objCommunityDispatcher.tabSettings, objCommunityDispatcher.recordTypeVisibilities, objCommunityDispatcher.apexClasses), createTabAndRecordTypePermission('FSL_Resource', 'Field Service Resource', objResource.tabSettings, objResource.recordTypeVisibilities, objResource.apexClasses)];

        if (objIntegration) {
            promises.push(createTabAndRecordTypePermission('sfdc_fieldservice', 'Field Service Integration', objIntegration.tabSettings, objIntegration.recordTypeVisibilities, objIntegration.apexClasses));
        }

        Promise.all(promises).then(function () {
            resolve();
        }, function () {
            resolve();
        });
    });
}

/**
 * Helper: Build the updateMetadata SOAP body
 * @param {string} existingMetadata - The existing metadata
 * @param {string} psFullNameToUse - The full name of the permission set to use
 * @param {Array} tabSettings - The tab settings to update
 * @param {Array} recordTypeVisibilities - The record type visibilities to update
 * @param {Array} apexClasses - The apex classes to update
 * @param {string} sessionId - The session ID
 */
function buildUpdateBody(existingMetadata, psFullNameToUse, tabSettings, recordTypeVisibilities, apexClasses, sessionId) {
    // Ensure <fullName> is correct
    existingMetadata = existingMetadata.replace(/<fullName>.*?<\/fullName>/, '<fullName>' + psFullNameToUse + '</fullName>');

    // --- Merge Tab Settings ---
    // Extract all existing <tabSettings> from the metadata
    var existingTabSettings = [];
    var tabSettingsRegex = /<tabSettings>([\s\S]*?)<\/tabSettings>/g;
    var match = void 0;
    while ((match = tabSettingsRegex.exec(existingMetadata)) !== null) {
        var block = match[1];
        var tabMatch = block.match(/<tab>([\s\S]*?)<\/tab>/);
        var visibilityMatch = block.match(/<visibility>([\s\S]*?)<\/visibility>/);
        if (tabMatch && visibilityMatch) {
            existingTabSettings.push({
                tab: tabMatch[1],
                visibility: visibilityMatch[1]
            });
        }
    }
    // Build a map of existing tab settings
    var mergedTabSettingsMap = {};
    for (var i = 0; i < existingTabSettings.length; i++) {
        mergedTabSettingsMap[existingTabSettings[i].tab] = existingTabSettings[i].visibility;
    }
    // Overwrite/add with new tabSettings
    for (var k = 0; k < tabSettings.length; k++) {
        mergedTabSettingsMap[tabSettings[k].tab] = tabSettings[k].visibility;
    }

    // Convert merged map back to array
    var mergedTabSettings = [];
    for (var tab in mergedTabSettingsMap) {
        mergedTabSettings.push({
            tab: tab,
            visibility: mergedTabSettingsMap[tab]
        });
    }

    // --- Merge Record Type Visibilities ---
    // Extract all existing <recordTypeVisibilities> from the metadata
    var existingRecordTypeVisibilities = [];
    var recordTypeVisibilitiesRegex = /<recordTypeVisibilities>([\s\S]*?)<\/recordTypeVisibilities>/g;
    while ((match = recordTypeVisibilitiesRegex.exec(existingMetadata)) !== null) {
        var _block = match[1];
        var recordTypeMatch = _block.match(/<recordType>([\s\S]*?)<\/recordType>/);
        var visibleMatch = _block.match(/<visible>([\s\S]*?)<\/visible>/);
        if (recordTypeMatch && visibleMatch) {
            existingRecordTypeVisibilities.push({
                recordType: recordTypeMatch[1],
                visible: visibleMatch[1]
            });
        }
    }
    // Build a map of existing record type visibilities
    var mergedRecordTypeVisibilitiesMap = {};
    for (var _i = 0; _i < existingRecordTypeVisibilities.length; _i++) {
        mergedRecordTypeVisibilitiesMap[existingRecordTypeVisibilities[_i].recordType] = existingRecordTypeVisibilities[_i].visible;
    }
    // Overwrite/add with new recordTypeVisibilities
    for (var _k = 0; _k < recordTypeVisibilities.length; _k++) {
        mergedRecordTypeVisibilitiesMap[recordTypeVisibilities[_k].recordType] = recordTypeVisibilities[_k].visible;
    }

    // Convert merged map back to array
    var mergedRecordTypeVisibilities = [];
    for (var recordType in mergedRecordTypeVisibilitiesMap) {
        mergedRecordTypeVisibilities.push({
            recordType: recordType,
            visible: mergedRecordTypeVisibilitiesMap[recordType]
        });
    }

    // Remove old entries AFTER extraction
    existingMetadata = existingMetadata.replace(/<tabSettings>[\s\S]*?<\/tabSettings>/g, '');
    existingMetadata = existingMetadata.replace(/<recordTypeVisibilities>[\s\S]*?<\/recordTypeVisibilities>/g, '');

    // --- Merge Apex Classes ---
    // Extract all existing <classAccesses> from the metadata
    var existingClassAccesses = [];
    var classAccessesRegex = /<classAccesses>([\s\S]*?)<\/classAccesses>/g;
    while ((match = classAccessesRegex.exec(existingMetadata)) !== null) {
        var _block2 = match[1];
        var apexClassMatch = _block2.match(/<apexClass>([\s\S]*?)<\/apexClass>/);
        var enabledMatch = _block2.match(/<enabled>([\s\S]*?)<\/enabled>/);
        if (apexClassMatch && enabledMatch) {
            existingClassAccesses.push({
                apexClass: apexClassMatch[1],
                enabled: enabledMatch[1]
            });
        }
    }
    // Build a map of existing classes
    var mergedApexClassesMap = {};
    for (var _i2 = 0; _i2 < existingClassAccesses.length; _i2++) {
        mergedApexClassesMap[existingClassAccesses[_i2].apexClass] = existingClassAccesses[_i2].enabled;
    }
    // Overwrite/add with new apexClasses
    for (var _k2 = 0; _k2 < apexClasses.length; _k2++) {
        mergedApexClassesMap[apexClasses[_k2].apexClass] = apexClasses[_k2].enabled;
    }
    // Convert merged map back to array
    var mergedApexClasses = [];
    for (var apexClass in mergedApexClassesMap) {
        mergedApexClasses.push({
            apexClass: apexClass,
            enabled: mergedApexClassesMap[apexClass]
        });
    }
    // Remove all old <classAccesses> from metadata
    existingMetadata = existingMetadata.replace(/<classAccesses>[\s\S]*?<\/classAccesses>/g, '');

    var soapPermissionsString = '';
    for (var _i3 = 0; _i3 < mergedTabSettings.length; _i3++) {
        soapPermissionsString += '<tabSettings>' + '<tab>' + mergedTabSettings[_i3].tab + '</tab>' + '<visibility>' + mergedTabSettings[_i3].visibility + '</visibility>' + '</tabSettings>';
    }
    for (var j = 0; j < mergedRecordTypeVisibilities.length; j++) {
        soapPermissionsString += '<recordTypeVisibilities>' + '<recordType>' + mergedRecordTypeVisibilities[j].recordType + '</recordType>' + '<visible>' + mergedRecordTypeVisibilities[j].visible + '</visible>' + '</recordTypeVisibilities>';
    }
    for (var _k3 = 0; _k3 < mergedApexClasses.length; _k3++) {
        soapPermissionsString += '<classAccesses>' + '<apexClass>' + mergedApexClasses[_k3].apexClass + '</apexClass>' + '<enabled>' + mergedApexClasses[_k3].enabled + '</enabled>' + '</classAccesses>';
    }
    // Insert new permissions before closing </met:metadata>
    var updatedMetadata = existingMetadata.replace('</met:metadata>', soapPermissionsString + '</met:metadata>');
    var dataStr = '<soapenv:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:met="http://soap.sforce.com/2006/04/metadata">' + '<soapenv:Header>' + '<met:SessionHeader>' + '<met:sessionId>' + sessionId + '</met:sessionId>' + '</met:SessionHeader>' + '</soapenv:Header>' + '<soapenv:Body>' + '<met:updateMetadata>' + updatedMetadata + '</met:updateMetadata>' + '</soapenv:Body>' + '</soapenv:Envelope>';
    return dataStr;
}

/**
 * Helper: Read and update the permission set
 * @param {string} psFullNameToUse - The full name of the permission set to use
 * @param {Array} tabSettings - The tab settings to update
 * @param {Array} recordTypeVisibilities - The record type visibilities to update
 * @param {Array} apexClasses - The apex classes to update
 * @param {string} sessionId - The session ID
 * @param {string} baseUrl - The base URL
 * @param {function} resolve - The resolve function
 */
function readAndUpdate(psFullNameToUse, tabSettings, recordTypeVisibilities, apexClasses, sessionId, baseUrl, resolve) {
    // Read full metadata first
    var readBody = '<soapenv:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:met="http://soap.sforce.com/2006/04/metadata">' + '<soapenv:Header>' + '<met:SessionHeader>' + '<met:sessionId>' + sessionId + '</met:sessionId>' + '</met:SessionHeader>' + '</soapenv:Header>' + '<soapenv:Body>' + '<met:readMetadata>' + '<metadataType>PermissionSet</metadataType>' + '<fullName>' + psFullNameToUse + '</fullName>' + '</met:readMetadata>' + '</soapenv:Body>' + '</soapenv:Envelope>';

    window.$.ajax({
        url: baseUrl + '/services/Soap/m/64.0',
        type: 'POST',
        dataType: 'xml',
        data: readBody,
        beforeSend: function beforeSend(xhr) {
            xhr.setRequestHeader('Content-Type', 'text/xml');
            xhr.setRequestHeader('SOAPAction', '""');
        }
    }).then(function (res, textStatus, jqXHR) {
        // Extract <met:metadata ...>...</met:metadata> from response
        var xmlText = new XMLSerializer().serializeToString(res.documentElement);

        // Check for insufficient access error
        if (xmlText.includes('INSUFFICIENT_ACCESS')) {
            console.log('User does not have permission to modify permission sets. Continuing without metadata update.');
            resolve();
            return;
        }

        var match = xmlText.match(/(<records[\s\S]*?<\/records>)/);
        if (!match) {
            resolve();
            return;
        }
        var existingMetadata = match[1];

        // Extract the content inside the records tags (remove the records wrapper)
        var recordsContent = existingMetadata.replace(/<records[^>]*>/, '').replace(/<\/records>/, '');

        // Wrap the content in proper metadata tags for the SOAP API
        existingMetadata = '<met:metadata xmlns:met="http://soap.sforce.com/2006/04/metadata" xsi:type="met:PermissionSet">' + recordsContent + '</met:metadata>';

        // Update with new permissions
        var updateBody = buildUpdateBody(existingMetadata, psFullNameToUse, tabSettings, recordTypeVisibilities, apexClasses, sessionId);
        // Send updateMetadata request
        window.$.ajax({
            url: baseUrl + '/services/Soap/m/64.0',
            type: 'POST',
            dataType: 'xml',
            data: updateBody,
            beforeSend: function beforeSend(xhr) {
                xhr.setRequestHeader('Content-Type', 'text/xml');
                xhr.setRequestHeader('SOAPAction', '""');
            }
        }).then(function (res2, textStatus2, jqXHR2) {
            resolve();
        }, function (jqXHR2, textStatus2, errorThrown2) {
            console.log('Failed to update permissions on load of VF');
            reject();
        });
    }, function (jqXHR, textStatus, errorThrown) {
        // Check if the error is due to insufficient access
        var responseText = jqXHR.responseText || '';
        if (responseText.includes('INSUFFICIENT_ACCESS')) {
            console.log('User does not have permission to read permission sets. Continuing without metadata update.');
            resolve();
            return;
        }

        console.log('Failed to read permission set metadata');
        reject();
    });
}

function createTabAndRecordTypePermission(name, label, tabSettings, recordTypeVisibilities, apexClasses) {
    return new Promise(function (resolve, reject) {
        var baseUrl = window.location.origin,
            psFullName = name != 'sfdc_fieldservice' ? name + '_Permissions' : name;

        if (psFullName === 'sfdc_fieldservice') {
            Visualforce.remoting.Manager.invokeAction(RemoteActions.getPermissionSetDescription, function (response, ev) {
                if (ev.status && response && typeof response === 'string' && response.indexOf('Licenseless') !== -1) {
                    readAndUpdate('sfdcInternalInt__' + name, tabSettings, recordTypeVisibilities, apexClasses, sessionId, baseUrl, resolve);
                } else {
                    readAndUpdate(psFullName, tabSettings, recordTypeVisibilities, apexClasses, sessionId, baseUrl, resolve);
                }
            }, { buffer: false, timeout: 120000 });
        } else {
            readAndUpdate(psFullName, tabSettings, recordTypeVisibilities, apexClasses, sessionId, baseUrl, resolve);
        }
    });
}

bootstrap.handleError = function (ev) {

    var messageInsideLabelsToShow = false,
        labelsToShowToUser = {
        no_dispatcher_license_found: true,
        Apex_CPU_time_limit_exceeded: true
    };

    for (var label in labelsToShowToUser) {
        if (customLabels[label] === ev.message) messageInsideLabelsToShow = true;
    }

    if (ev.message.toLowerCase().indexOf('dml') > -1) cantLoadGantt(customLabels.no_dispatcher_permissions_found.replace('{0}', '<a href="vf066_settings#page=0&tab=1" target="_blank">').replace('{1}', '</a>'));else if (ev.type === 'operatingHours') cantLoadGantt(customLabels.dispatcher_console_error_loading + '<div class="otherMessage">' + customLabels.NoAccessToOperatingHours.replace('$0', ev.message) + '</div>');else if (messageInsideLabelsToShow) cantLoadGantt(ev.message);else {
        // error handled in getResourcesAndTerritoriesService 
        if (!ev.message.includes('TimeZone')) cantLoadGantt(customLabels.dispatcher_console_error_loading + '<div class="otherMessage">' + ev.message + '</div>');
    }
};

// this function is called from the chatter actions
bootstrap.UpdatePermissionSetsBootstrap = function (DocumentName, AppName) {

    Visualforce.remoting.Manager.invokeAction(sharedRemoteActions.updatePermissionSets, function (res, ev) {
        if (!res) {
            setSplashScreenTabDone('loading-permissions');
            angular.bootstrap(document.getElementById(DocumentName), [AppName]);
        } else {
            try {
                handleTabSettingAndRecordTypesPermissions(res).then(function () {
                    setSplashScreenTabDone('loading-permissions');
                    angular.bootstrap(document.getElementById(DocumentName), [AppName]);
                });
            } catch (err) {
                console.log(err);
                angular.bootstrap(document.getElementById(DocumentName), [AppName]);
            }
        }
    }, { buffer: false, timeout: 120000 });
};