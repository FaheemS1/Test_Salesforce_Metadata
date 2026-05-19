'use strict';

(function () {
    AgentforceSchedulingIntroLightboxService.$inject = ['$q', '$compile', '$rootScope', 'userSettingsManager', 'StateService', 'servicesService'];

    angular.module('serviceExpert').factory('AgentforceSchedulingIntroLightboxService', AgentforceSchedulingIntroLightboxService);

    function AgentforceSchedulingIntroLightboxService($q, $compile, $rootScope, userSettingsManager, StateService, servicesService) {

        var $scope = null;
        var currentSAId = '';

        function initializeScope(serviceId) {
            $scope = $rootScope.$new(true);
            currentSAId = serviceId;
            $scope.einstein = staticResources.ASAIntro_astro_png;
            $scope.hideIntroModal = false;
            $scope.applyIntroClicked = applyIntroClicked;
        }

        function setupEventListeners(lightboxDomElement) {
            // ESC key handler
            $scope.$on('keypress', function (broadcastData, e) {
                if (e.which === 27) {
                    $scope.$evalAsync(function () {
                        $scope.closeLightbox();
                    });
                }
            });

            // Cleanup on scope destruction
            $scope.$on('$destroy', function () {
                return lightboxDomElement.remove();
            });
        }

        function setupLightbox() {
            var lightboxDomElement = generateTemplate();
            lightboxDomElement.find('#ASALightbox').draggable({ containment: 'document', handle: '#HideIntroModalLightboxHeader' });

            angular.element('body').append(lightboxDomElement);

            return lightboxDomElement;
        }

        function renderLightbox(lightboxDomElement) {
            $compile(lightboxDomElement)($scope);
            lightboxDomElement.show();
            StateService.setLightBoxStatus();
        }

        function closeLightbox() {
            StateService.setLightBoxStatus(false);
            $scope.$destroy();
        }

        function applyIntroClicked() {
            userSettingsManager.SetUserSettingsProperty('HideSchedulingAgentIntro__c', $scope.hideIntroModal);
            closeLightbox();
            servicesService.runRescheduleWithEinstein(currentSAId);
        }

        function open(serviceId) {
            // Initialize scope and check if we should show the modal
            initializeScope(serviceId);

            // Setup and render lightbox
            var lightboxDomElement = setupLightbox();

            // Setup event handlers
            setupEventListeners(lightboxDomElement);

            // Set close function on scope
            $scope.closeLightbox = closeLightbox;

            // Render the lightbox
            renderLightbox(lightboxDomElement);
        }
        // DOM element
        function generateTemplate() {
            return angular.element('\n            <div class="LightboxBlackContainer" id="ASAIntroPopup" >\n                <div id="ASALightbox" class="LightboxContainer introModalWindow " >\n                    <div class="lightboxHeaderContainer introHeaderContainer" id="HideIntroModalLightboxHeader">\n                        <svg ng-click="closeLightbox()" aria-hidden="true" class="slds-icon CloseLightbox" fsl-key-press tabindex="0">\n                            <use xlink:href="' + lsdIcons.close + '"></use>\n                        </svg>\n                            <!-- Icon on the left side -->\n                         <svg aria-hidden="true" class="slds-icon introHeaderIcon">\n                            <use xlink:href="' + lsdIcons.sparkles + '"></use>\n                          </svg>\n                        <h1 class="introHeaderText">' + customLabels.ASAIntroModalTitle + '</h1>\n                    </div>\n                    \n                    \n                     <div class="lightboxContentContainer">\n                        <!-- First Row: The ASAIntroModalBodyText1 -->\n                        <div>\n                            <label class="onboardingText" >\n                                ' + customLabels.ASAIntroModalBodyText1 + '\n                            </label>\n                        </div>\n\n                    \n                        <!-- Second Row: Image on the left and Text (list) on the right -->\n                        <div class="slds-grid slds-m-top_large" style="display: flex;">\n                            <!-- Image on the left side -->\n                            <div class="slds-col slds-size_1-of-3 slds-p-right_large slds-flex slds-align-top">\n                                <img  class="einstein-dd-onboarding-image"  src={{einstein}} alt="' + customLabels.ASAIntroModalImageAlt + '" />\n                            </div>\n                    \n                            <!-- Text content on the right side -->\n                            <div class="slds-col slds-size_2-of-3 slds-text-align_left slds-p-left_large slds-flex slds-flex_column"  style="margin-top: 16px;">\n                                <span>\n                                    <label class="onboardingBoldText" >\n                                    ' + customLabels.ASAIntroModalBodyText2 + '</label>\n                                </span>\n                                <!--style="list-style-type: decimal; padding-left: 20px; line-height: 20px;"-->\n                                <ol class="onboardingText" >\n                                    <li>' + customLabels.ASAIntroModalBodyOl1 + '</li>\n                                    <li>' + customLabels.ASAIntroModalBodyOl2 + '</li>\n                                    <li>' + customLabels.ASAIntroModalBodyOl3 + '</li>\n                                    <li>' + customLabels.ASAIntroModalBodyOl4 + '</li>\n                                    <li>' + customLabels.ASAIntroModalBodyOl5 + '</li>\n                                </ol>\n                            </div>\n                        </div>\n                    </div>\n                    \n                     <div class="introFooterControllers ">\n                        <div class="hideIntroCheckbox">\n                              <input type="checkbox" ng-model="hideIntroModal">\n                               <label>' + customLabels.ASAIntroModalBodyCheckbox + '\n                            </label>\n                        </div>\n                        <div class="buttonContainer">\n                            <button class="introBtnCancel introBtnCancelText introButtonsText" ng-click="closeLightbox()">' + customLabels.ASAIntroModalCancel + '</button>\n                            <button class="introApplyBtn introButtonsText"  ng-click="applyIntroClicked()">\n                            <svg aria-hidden="true" class="introApplyBtnIcon">\n                                <use xlink:href="' + lsdIcons.sparkles + '"></use>\n                            </svg>\n    \n                            ' + customLabels.ASAIntroModalGetStarted + '</button> <!-- ng-disabled="nonSelected()"-->\n                        </div>\n                     </div>   \n            </div>\n            ');
        }

        // This will be our factory
        return {
            open: open
        };
    }
})();