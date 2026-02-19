/**
 * TEST COVERAGE:
 * Endpoints - GET eapi-bms-proxy-hq:
 * 
 * /compensationgrades
 * /dutystation
 * /financialinstitutions
 * /genericcountrycc
 * /genericpositions
 * /genericsupplier
 * /genericworktag
 * /leaveevents
 * /locations
 * /miscpayee
 * /miscpayeestatus
 * /miscpayment
 * /orghierarchy
 * /payee
 * /paymenttypes
 * /payrollinputs
 * /travelrequests
 * /UNexchangerates
 * /workerdata
 * /costcenterandfunds
 * /organization
 * /perdiemrates
 * 
 * Type: Security
 * 
 * PIPELINE STAGE:
 * - Pipeline: Build
 * 
 * ENVIRONMENTS:
 * - DEV
 * 
 * Logs:
 * INT231
 * INT175
 * INT294
 * INT233
 * INT129
 * INT140
 * INT107
 * INT38
 * INT108
 * INT287
 * INT285
 * INT336
 * INT286
 * INT293
 * INT370
 * INT350
 * INT90 & INT91
 * INT126c
 * INT328
 * INT365
 * INT476
 * 
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { getCompleteHeaderAuthScenarios } from '@data/negative-auth-scenarios';
import { mapScenarioNamesToIds } from '@utils/scenarios-mapper';
import { BAD_REQUEST, MISSING_CORRELATION_ID } from '@data/constant-messages';
import { regularHeaderSet } from '@data/headers';
import { HttpStatusCode } from '@data/statusCodes';
import { HTTPS } from '@data/protocols';
import { filledStaffingStatusParameter } from '@data/genericpositions/genericpositions-parameters';
import { validMiscellaneousPayeeIDParameter } from '@data/payee/payee-parameters';
import { validOgranizationAndStartDateWithEndDateParameters } from '@data/leaveevents/leaveevents-parameters';
import { workerDetailsWorkerTypeParameter } from '@data/workerdata/workerdata-parameters';
import { validFullSourceParametersSet } from '@data/organization/organization-parameters';
import { expenseItemWorktagTypeIdParameter } from '@data/genericworktag/genericworktag-parameters';
import { pageAndPageSizeParameter } from '@data/parameters';
import { ACTIVE_ENVIRONMENT, pickForEnvironment, testCaseId } from '@utils/env-utils';

const endpoints = [
  {
    endpointPath: '/bmscheck',
    scenarioIds: ['110213', '110214', '110215', '110216', '110217', '110218', '110219', '110220', '110221', '110222',
      '110223', '110224', '110225', '110226', '110227', '110228', '110229', '110230', '110231', '110232', 
      '110233', '110234', '110235', '110236', '110237', '110238'],
    missingCorrelationIdScenarioId: '110239',
    redirectScenarioId: '110240',
    queryParams: ''
  },
  {
    endpointPath: '/compensationgrades',
    scenarioIds: ['94772', '94774', '94775', '94776', '94777', '94778', '94779', '94780', '94782', '94784',
      '94785', '94786', '94787', '94788', '94789', '94790', '94791', '94792', '94793', '94794', 
      '94795', '102474', '102476', '102477', '102478', '102479'],
    missingCorrelationIdScenarioId: '94800',
    redirectScenarioId: '106650',
    queryParams: ''
  },
  // TODO: Re-enable when dutystation endpoint is restored (Ticket: https://dev.azure.com/WHOHQ/BMSDEVOPS/_workitems/edit/122362)
  /**
   * FIXME: Decommissioned
  {
    endpointPath: '/financialinstitutions',
    scenarioIds: ['98770', '98771', '98772', '98773', '98774', '98775', '98776', '98777', '98778', '98779',
      '98780', '98781', '98782', '98783', '98784', '98785', '98786', '98787', '98788', '98789', 
      '98790', '102561', '102562', '102563', '102564', '102565'],
    missingCorrelationIdScenarioId: '98791',
    redirectScenarioId: '106657',
    queryParams: ''
  },
  /** */
  {
    endpointPath: '/genericcountrycc',
    scenarioIds: ['98798', '98799', '98800', '98801', '98802', '98803', '98804', '98805', '98806', '98807',
      '98808', '98809', '98810', '98811', '98812', '98813', '98814', '98815', '98816', '98817', 
      '98818', '102531', '102532', '102533', '102534', '102535'],
    missingCorrelationIdScenarioId: '98819',
    redirectScenarioId: '106651',
    queryParams: ''
  },
  {
    endpointPath: '/genericpositions',
    scenarioIds: ['98554', '98555', '98556', '98557', '98558', '98559', '98560', '98561', '98562', '98563',
      '98564', '98565', '98566', '98567', '98568', '98569', '98570', '98571', '98572', '98573', 
      '98574', '102511', '102512', '102513', '102514', '102515'],
    missingCorrelationIdScenarioId: '98575',
    redirectScenarioId: '106647',
    queryParams: filledStaffingStatusParameter as any
  },
  /**
   * FIXME: Decommissioned
  {
    endpointPath: '/genericsupplier',
    scenarioIds: ['98841', '98842', '98843', '98844', '98845', '98846', '98847', '98848', '98849', '98850',
      '98851', '98852', '98853', '98854', '98855', '98856', '98857', '98858', '98859', '98860', 
      '98861', '102516', '102517', '102518', '102519', '102520'],
    missingCorrelationIdScenarioId: '98862',
    redirectScenarioId: '106648',
    queryParams: validLastFunctionallyUpdatedParameter
  },
  /** */
  {
    endpointPath: '/genericworktag',
    scenarioIds: ['99173', '99174', '99175', '99176', '99177', '99178', '99179', '99180', '99181', '99182',
      '99183', '99184', '99185', '99186', '99187', '99188', '99189', '99190', '99191', '99192', 
      '99193', '102490', '102491', '102492', '102493', '102494'],
    missingCorrelationIdScenarioId: '99194',
    redirectScenarioId: '106643',
    queryParams: expenseItemWorktagTypeIdParameter
  },
  {
    endpointPath: '/leaveevents',
    scenarioIds: ['94962', '94963', '94964', '94965', '94966', '94967', '94968', '94969', '94970', '94971',
      '94972', '94973', '94974', '94975', '94976', '94977', '94978', '94979', '94980', '94981', 
      '94982', '102480', '102481', '102482', '102483', '102484'],
    missingCorrelationIdScenarioId: '94983',
    redirectScenarioId: '106641',
    queryParams: validOgranizationAndStartDateWithEndDateParameters
  },
  {
    endpointPath: '/locations',
    scenarioIds: ['98582', '98583', '98584', '98585', '98586', '98587', '98588', '98589', '98590', '98591',
      '98592', '98593', '98594', '98595', '98596', '98597', '98598', '98599', '98600', '98601', 
      '98602', '102495', '102496', '102497', '102498', '102499'],
    missingCorrelationIdScenarioId: '98603',
    redirectScenarioId: '106644',
    queryParams: ''
  },
  /**
   * FIXME: Decommissioned
  {
    endpointPath: '/miscpayee',
    scenarioIds: ['98473', '98474', '98475', '98476', '98477', '98478', '98479', '98480', '98481', '98482',
      '98483', '98484', '98485', '98486', '98487', '98488', '98489', '98490', '98491', '98492', 
      '98493', '102536', '102537', '102538', '102539', '102540'],
    missingCorrelationIdScenarioId: '98494',
    redirectScenarioId: '106655',
    queryParams: ''
  },
  /** */

  // {
  //   endpointPath: '/miscpayeestatus',
  //   scenarioIds: ['98897', '98898', '98899', '98900', '98901', '98902', '98903', '98904', '98905', '98906',
  //     '98907', '98908', '98909', '98910', '98911', '98912', '98913', '98914', '98915', '98916', 
  //     '98917', '102546', '102547', '102548', '102549', '102550'],
  //   missingCorrelationIdScenarioId: '98918',
  //   redirectScenarioId: '106652',
  //   queryParams: ''
  // },
  // {
  //   endpointPath: '/miscpayment',
  //   scenarioIds: ['98702', '98703', '98704', '98705', '98706', '98707', '98708', '98709', '98710', '98711',
  //     '98712', '98713', '98714', '98715', '98716', '98717', '98718', '98719', '98720', '98721', 
  //     '98722', '102541', '102542', '102543', '102544', '102545'],
  //   missingCorrelationIdScenarioId: '98723',
  //   redirectScenarioId: '106653',
  //   queryParams: notSatisfiedWIDParameter
  // },
  {
    endpointPath: '/orghierarchy',
    scenarioIds: ['98509', '98510', '98511', '98512', '98513', '98514', '98515', '98516', '98517', '98518',
      '98519', '98520', '98521', '98522', '98523', '98524', '98525', '98526', '98527', '98528', 
      '98529', '102566', '102567', '102568', '102569', '102570'],
    missingCorrelationIdScenarioId: '98530',
    redirectScenarioId: '106658',
    queryParams: ''
  },
  {
    endpointPath: '/payee',
    scenarioIds: ['98926', '98927', '98928', '98929', '98930', '98931', '98932', '98933', '98934', '98935',
      '98936', '98937', '98938', '98939', '98940', '98941', '98942', '98943', '98944', '98945', 
      '98946', '102551', '102552', '102553', '102554', '102555'],
    missingCorrelationIdScenarioId: '98947',
    redirectScenarioId: '106654',
    queryParams: validMiscellaneousPayeeIDParameter
  },
  {
    endpointPath: '/paymenttypes',
    scenarioIds: ['98959', '98960', '98961', '98962', '98963', '98964', '98965', '98966', '98967', '98968',
      '98969', '98970', '98971', '98972', '98973', '98974', '98975', '98976', '98977', '98978', 
      '98979', '102556', '102557', '102558', '102559', '102560'],
    missingCorrelationIdScenarioId: '98980',
    redirectScenarioId: '106656',
    queryParams: ''
  },
  {
    endpointPath: '/payrollinputs',
    scenarioIds: ['99126', '99127', '99128', '99129', '99130', '99131', '99132', '99133', '99134', '99135',
      '99136', '99137', '99138', '99139', '99140', '99141', '99142', '99143', '99144', '99145',
      '99146', '102581', '102582', '102583', '102584', '102585'],
    missingCorrelationIdScenarioId: '99147',
    redirectScenarioId: '106661',
    queryParams: ''
  },
  /**
   * FIXME: Decommissioned
  {
    endpointPath: '/travelrequests',
    scenarioIds: ['98670', '98671', '98672', '98673', '98674', '98675', '98676', '98677', '98678', '98679',
      '98680', '98681', '98682', '98683', '98684', '98685', '98686', '98687', '98688', '98689', 
      '98690', '102571', '102572', '102573', '102574', '102575'],
    missingCorrelationIdScenarioId: '98691',
    redirectScenarioId: '106659',
    queryParams: viewAllParameter
  },
  /** */
  {
    endpointPath: '/UNexchangerates',
    scenarioIds: ['99001', '99002', '99003', '99004', '99005', '99006', '99007', '99008', '99009', '99010',
      '99011', '99012', '99013', '99014', '99015', '99016', '99017', '99018', '99019', '99020', 
      '99021', '102485', '102486', '102487', '102488', '102489'],
    missingCorrelationIdScenarioId: '99022',
    redirectScenarioId: '106642',
    queryParams: ''
  },
  {
    endpointPath: '/workerdata',
    scenarioIds: ['99050', '99051', '99052', '99053', '99054', '99055', '99056', '99057', '99058', '99059',
      '99060', '99061', '99062', '99063', '99064', '99065', '99066', '99067', '99068', '99069', 
      '99070', '102500', '102501', '102502', '102503', '102504'],
    missingCorrelationIdScenarioId: '99071',
    redirectScenarioId: '106645',
    queryParams: workerDetailsWorkerTypeParameter
  },
  {
    endpointPath: '/costcenterandfunds',
    scenarioIds: ['108908', '108909', '108910', '108911', '108912', '108913', '108915', '108916', '108917', '108918',
      '108919', '108920', '108921', '108922', '108923', '108924', '108925', '108926', '108929', '108930', 
      '108931', '108933', '108934', '108935', '108936', '108937'],
    missingCorrelationIdScenarioId: '108932',
    redirectScenarioId: '108938',
    queryParams: pageAndPageSizeParameter
  },
  {
    endpointPath: '/organization',
    scenarioIds: ['109188', '109189', '109190', '109191', '109192', '109193', '109194', '109195', '109197', '109198',
      '109199', '109201', '109202', '109203', '109204', '109205', '109207', '109208', '109209', '109211', 
      '109212', '109214', '109215', '109216', '109227', '109228'],
    missingCorrelationIdScenarioId: '109213',
    redirectScenarioId: '109229',
    queryParams: validFullSourceParametersSet
  },
  {
    endpointPath: '/perdiemrates',
    scenarioIds: ['112947', '112948', '112949', '112950', '112951', '112952', '112953', '112954', '112955', '112956',
      '112957', '112958', '112959', '112960', '112961', '112962', '112963', '112964', '112965', '112966', 
      '112967', '112969', '112970', '112971', '112972', '112973'],
    missingCorrelationIdScenarioId: '112968',
    redirectScenarioId: '112974',
    queryParams: pageAndPageSizeParameter
  },
];

test.describe(
  'GET endpoints security tests', { tag: ['@v3', '@v4', '@security'] }, () => {
    const negativeAuthScenarios = getCompleteHeaderAuthScenarios();

    for (const ep of endpoints) {
      test.describe(`Endpoint: ${ep.endpointPath}`, () => {
        const idsForEnv = pickForEnvironment(ep.scenarioIds, ACTIVE_ENVIRONMENT) || [];
        if (!idsForEnv.length) {
          test.describe.skip(`Endpoint: ${ep.endpointPath}`, () => { });
          return;
        }
        const mappedScenarios = mapScenarioNamesToIds(idsForEnv, negativeAuthScenarios);

        for (const headerScenario of mappedScenarios) {
          test.describe(`Parameterized scenarios`, () => {
            test.use({ headerScenario });
            test(`${headerScenario.name}${testCaseId(headerScenario.caseId)} for ${ep.endpointPath}`, async ({ apiClient, headersWithUniqueCorrelationId, headerScenario }) => {
              apiClient.eapiBmsProxy.clearHeaders().withHeaders(headersWithUniqueCorrelationId);
              const response = await apiClient.eapiBmsProxy.getOn(ep.endpointPath, ep.queryParams);
              expect(response.status()).toEqual(headerScenario.expectedStatus);
              expect(await response.json()).toEqual({ error: headerScenario.expectedError });
            });
          });
        }

        test(`When "x-correlation-id" is missing for ${ep.endpointPath}, returns 400 error${testCaseId(pickForEnvironment(ep.missingCorrelationIdScenarioId, ACTIVE_ENVIRONMENT))}`, 
          async ({ apiClient }) => {
            apiClient.eapiBmsProxy.clearHeaders().withHeaders(regularHeaderSet.validHeadersWithoutCorrelationId);
            const response = await apiClient.eapiBmsProxy.getOn(ep.endpointPath, ep.queryParams);
            expect(response.status()).toEqual(HttpStatusCode.BadRequest);
            expect(await response.json()).toHaveProperty('errorType', BAD_REQUEST);
            expect(await response.json()).toHaveProperty('detail', MISSING_CORRELATION_ID);
          });

        test(`Should handle HTTP 301 redirect correctly for ${ep.endpointPath}${testCaseId(pickForEnvironment(ep.redirectScenarioId, ACTIVE_ENVIRONMENT))}`,
          async ({ apiClient }) => {
            const currentBaseUrl = apiClient.eapiBmsProxy.getBaseUrl();
            const httpBaseUrl = currentBaseUrl.replace('https://', 'http://');
            apiClient.eapiBmsProxy.setBaseUrl(httpBaseUrl);

            const response = await apiClient.eapiBmsProxy.getOn(ep.endpointPath, ep.queryParams);
            expect(response.status()).toEqual(HttpStatusCode.MovedPermanently);
            expect(response.headers()['location']).toContain(HTTPS);
          });
      });
    }
  }
);
