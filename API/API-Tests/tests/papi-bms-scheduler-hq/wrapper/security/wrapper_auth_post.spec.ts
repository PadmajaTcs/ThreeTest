/**
 * TEST COVERAGE:
 * Endpoint: POST papi-bms-scheduler /wrapper/*
 * Type: Security
 *
 * PIPELINE STAGE:
 * - Pipeline: Build
 * 
 * ENVIRONMENTS:
 * - DEV
 * - SIT
 * 
 * Notes:
 * - No @dev/@sit/@uat tags. Environment is selected via Environment variable.
 * - Azure Test Plans maps runs to DEV/SIT/UAT via Configuration (use ADO_CONFIG_ID).
 */

import { expect, test } from '@fixtures/apiFixtureV2';
import { regularHeaderSet } from '@data/headers';
import { getCompleteHeaderAuthScenarios } from '@data/negative-auth-scenarios';
import { HttpStatusCode } from '@data/statusCodes';
import { BAD_REQUEST, MISSING_CORRELATION_ID } from '@data/constant-messages';
import { mapScenarioNamesToIds } from '@utils/scenarios-mapper';
import { HTTP, HTTPS } from '@data/protocols';
import { SecurityEndpointDef } from '@interfaces/Endpoint';
import { ACTIVE_ENVIRONMENT, pickForEnvironment, testCaseId } from '@utils/env-utils';

const endpoints: SecurityEndpointDef[] = [
  {
    endpointPath: '/synctravelprofilestospm',
    scenarioIds: ['117781', '117782', '117783', '117784', '117785', '117786', '117787', '117788', '117789', '117790', '117791', '117792', '117793', '117794', '117795', '117796', '117797', '117798', '117799', '117800', '117801', '117808', '117803', '117805', '117806', '117807'],
    missingCorrelationIdScenarioId: '117802',
    redirectScenarioId: '117809',
  },
  {
    endpointPath: '/syncprojectorganizations2concur',
    scenarioIds: ['117752', '117753', '117754', '117755', '117756', '117757', '117758', '117759', '117760', '117761', '117762', '117763', '117764', '117765', '117766', '117767', '117768', '117769', '117770', '117771', '117772', '117778', '117774', '117775', '117776', '117777'],
    missingCorrelationIdScenarioId: '117773',
    redirectScenarioId: '117779',
  },
  {
    endpointPath: '/syncgradedemergencies',
    scenarioIds: ['117694', '117695', '117696', '117697', '117698', '117699', '117700', '117701', '117702', '117703', '117704', '117705', '117706', '117707', '117708', '117709', '117710', '117711', '117712', '117713', '117714', '117721', '117716', '117717', '117719', '117720'],
    missingCorrelationIdScenarioId: '117715',
    redirectScenarioId: '117722',
  },
  {
    endpointPath: '/syncupdatewdbpstep',
    scenarioIds: ['118329', '118330', '118331', '118332', '118333', '118334', '118335', '118336', '118337', '118338', '118339', '118340', '118341', '118342', '118343', '118344', '118345', '118346', '118347', '118348', '118349', '118355', '118351', '118352', '118353', '118354'],
    missingCorrelationIdScenarioId: '118350',
    redirectScenarioId: '118356',
  },
  {
    endpointPath: '/syncprojectapprovers2concur',
    scenarioIds: ['118508', '118509', '118510', '118511', '118512', '118513', '118514', '118515', '118516', '118517', '118518', '118519', '118520', '118521', '118522', '118523', '118524', '118525', '118526', '118527', '118528', '118534', '118530', '118531', '118532', '118533'],
    missingCorrelationIdScenarioId: '118529',
    redirectScenarioId: '118535',
  },
  {
    endpointPath: '/syncpaymentstatus',
    scenarioIds: ['119235', '119236', '119237', '119238', '119239', '119240', '119241', '119242', '119243', '119244', '119245', '119246', '119247', '119248', '119249', '119250', '119251', '119252', '119253', '119254', '119255', '119261', '119257', '119258', '119259', '119260'],
    missingCorrelationIdScenarioId: '119256',
    redirectScenarioId: '119262',
  },
  {
    endpointPath: '/synctermdeposits',
    scenarioIds: ['120099', '120100', '120101', '120102', '120103', '120104', '120105', '120106', '120107', '120108', '120109', '120110', '120111', '120112', '120113', '120114', '120115', '120116', '120117', '120118', '120119', '120125', '120121', '120122', '120123', '120124'],
    missingCorrelationIdScenarioId: '120120',
    redirectScenarioId: '120126',
  },
  {
    endpointPath: '/synclocationdata',
    scenarioIds: ['120205', '120206', '120207', '120208', '120209', '120210', '120211', '120212', '120213', '120214', '120215', '120216', '120217', '120218', '120219', '120220', '120221', '120222', '120223', '120224', '120225', '120231', '120227', '120228', '120229', '120230'],
    missingCorrelationIdScenarioId: '120226',
    redirectScenarioId: '120232',
  },
  {
    endpointPath: '/syncprojectapprovers2cvent',
    scenarioIds: ['120236', '120237', '120238', '120239', '120240', '120241', '120242', '120243', '120244', '120245', '120246', '120247', '120248', '120249', '120250', '120251', '120252', '120253', '120254', '120255', '120256', '120262', '120258', '120259', '120260', '120261'],
    missingCorrelationIdScenarioId: '120257',
    redirectScenarioId: '120263',
  },
  {
    endpointPath: '/syncdelinquenttravelrequestflagging',
    scenarioIds: ['120266', '120267', '120268', '120269', '120270', '120271', '120272', '120273', '120274', '120275', '120276', '120277', '120278', '120279', '120280', '120281', '120282', '120283', '120284', '120285', '120286', '120292', '120288', '120289', '120290', '120291'],
    missingCorrelationIdScenarioId: '120287',
    redirectScenarioId: '120293',
  },
  {
    endpointPath: '/syncpoclosure',
    scenarioIds: ['120390', '120391', '120392', '120393', '120394', '120395', '120396', '120397', '120398', '120399', '120400', '120401', '120402', '120403', '120404', '120405', '120406', '120407', '120408', '120409', '120410', '120416', '120412', '120413', '120414', '120415'],
    missingCorrelationIdScenarioId: '120411',
    redirectScenarioId: '120417',
  },
  {
    endpointPath: '/syncfxdeals',
    scenarioIds: ['120676', '120677', '120678', '120679', '120680', '120681', '120682', '120683', '120684', '120685', '120686', '120687', '120688', '120689', '120690', '120691', '120692', '120693', '120694', '120695', '120696', '120702', '120698', '120699', '120700', '120701'],
    missingCorrelationIdScenarioId: '120697',
    redirectScenarioId: '120703',
  },
  {
    endpointPath: '/syncpayments',
    scenarioIds: ['120947', '120948', '120949', '120950', '120951', '120952', '120953', '120954', '120955', '120956', '120957', '120958', '120959', '120960', '120961', '120962', '120963', '120964', '120965', '120966', '120967', '120973', '120969', '120970', '120971', '120972'],
    missingCorrelationIdScenarioId: '120968',
    redirectScenarioId: '120974',
  },
  {
    endpointPath: '/syncnsmpsuppliersinboundprimary',
    scenarioIds: ['118771', '118772', '118773', '118774', '118775', '118776', '118777', '118778', '118779', '118780', '118781', '118782', '118783', '118784', '118785', '118786', '118787', '118788', '118789', '118790', '118791', '118797', '118793', '118794', '118795', '118796'],
    missingCorrelationIdScenarioId: '118792',
    redirectScenarioId: '118798',
  },
  {
    endpointPath: '/syncnsmpsuppliersinboundsecondary',
    scenarioIds: ['118799', '118800', '118801', '118802', '118803', '118804', '118805', '118806', '118807', '118808', '118809', '118810', '118811', '118812', '118813', '118814', '118815', '118816', '118817', '118818', '118819', '118825', '118821', '118822', '118823', '118824'],
    missingCorrelationIdScenarioId: '118820',
    redirectScenarioId: '118826',
  },
  {
    endpointPath: '/syncstafftravelerprofiles',
    scenarioIds: ['117665', '117666', '117667', '117668', '117669', '117670', '117671', '117672', '117673', '117674', '117675', '117676', '117677', '117678', '117679', '117680', '117681', '117682', '117683', '117684', '117685', '117691', '117687', '117688', '117689', '117690'],
    missingCorrelationIdScenarioId: '117686',
    redirectScenarioId: '117692',
  },
  {
    endpointPath: '/syncOrgUnitHierarchy',
    scenarioIds: ['117723', '117724', '117725', '117726', '117727', '117728', '117729', '117730', '117731', '117732', '117733', '117734', '117735', '117736', '117737', '117738', '117739', '117740', '117741', '117742', '117743', '117750', '117745', '117746', '117748', '117749'],
    missingCorrelationIdScenarioId: '117744',
    redirectScenarioId: '117751',
  },
  {
    endpointPath: '/syncpaymentmethods',
    scenarioIds: ['117810', '117811', '117812', '117813', '117814', '117815', '117816', '117817', '117818', '117819', '117820', '117821', '117822', '117823', '117824', '117825', '117826', '117827', '117828', '117829', '117830', '117836', '117832', '117833', '117834', '117835'],
    missingCorrelationIdScenarioId: '117831',
    redirectScenarioId: '117837',
  },
  {
    endpointPath: '/syncstaffmeetingparticipants',
    scenarioIds: ['117839', '117840', '117841', '117842', '117843', '117844', '117845', '117846', '117847', '117848', '117849', '117850', '117851', '117852', '117853', '117854', '117855', '117856', '117857', '117858', '117859', '117865', '117861', '117862', '117863', '117864'],
    missingCorrelationIdScenarioId: '117860',
    redirectScenarioId: '117866',
  },
  {
    endpointPath: '/syncdelegations',
    scenarioIds: ['118951', '118952', '118953', '118954', '118955', '118956', '118957', '118958', '118959', '118960', '118961', '118962', '118963', '118964', '118965', '118966', '118967', '118968', '118969', '118970', '118971', '118977', '118973', '118974', '118975', '118976'],
    missingCorrelationIdScenarioId: '118972',
    redirectScenarioId: '118978',
  },
  {
    endpointPath: '/syncawardsclosures',
    scenarioIds: ['118991', '118992', '118993', '118994', '118995', '118996', '118997', '118998', '118999', '119000', '119001', '119002', '119003', '119004', '119005', '119006', '119007', '119008', '119009', '119010', '119011', '119017', '119013', '119014', '119015', '119016'],
    missingCorrelationIdScenarioId: '119012',
    redirectScenarioId: '119018',
  },
  {
    endpointPath: '/syncawardnumbers',
    scenarioIds: ['119019', '119020', '119021', '119022', '119023', '119024', '119025', '119026', '119027', '119028', '119029', '119030', '119031', '119032', '119033', '119034', '119035', '119036', '119037', '119038', '119039', '119045', '119041', '119042', '119043', '119044'],
    missingCorrelationIdScenarioId: '119040',
    redirectScenarioId: '119046',
  },
  {
    endpointPath: '/syncpaymentmethodbankaccounts',
    scenarioIds: ['119047', '119048', '119049', '119050', '119051', '119052', '119053', '119054', '119055', '119056', '119057', '119058', '119059', '119060', '119061', '119062', '119063', '119064', '119065', '119066', '119067', '119073', '119069', '119070', '119071', '119072'],
    missingCorrelationIdScenarioId: '119068',
    redirectScenarioId: '119074',
  },
  {
    endpointPath: '/syncnsmpsuppliersoutbound',
    scenarioIds: ['119205', '119206', '119207', '119208', '119209', '119210', '119211', '119212', '119213', '119214', '119215', '119216', '119217', '119218', '119219', '119220', '119221', '119222', '119223', '119224', '119225', '119231', '119227', '119228', '119229', '119230'],
    missingCorrelationIdScenarioId: '119226',
    redirectScenarioId: '119232',
  },
  {
    endpointPath: '/syncstaffdependanttravelerprofiles',
    scenarioIds: ['119265', '119266', '119267', '119268', '119269', '119270', '119271', '119272', '119273', '119274', '119275', '119276', '119277', '119278', '119279', '119280', '119281', '119282', '119283', '119284', '119285', '119291', '119287', '119288', '119289', '119290'],
    missingCorrelationIdScenarioId: '119286',
    redirectScenarioId: '119292',
  },
  {
    endpointPath: '/syncnonstaffmeetingparticipants',
    scenarioIds: ['119133', '119134', '119135', '119136', '119137', '119138', '119139', '119140', '119141', '119142', '119143', '119144', '119145', '119146', '119147', '119148', '119149', '119150', '119151', '119152', '119153', '119159', '119155', '119156', '119157', '119158'],
    missingCorrelationIdScenarioId: '119154',
    redirectScenarioId: '119160',
  },
  {
    endpointPath: '/syncnonstafftravelerprofiles',
    scenarioIds: ['119342', '119343', '119344', '119345', '119346', '119347', '119348', '119349', '119350', '119351', '119352', '119353', '119354', '119355', '119356', '119357', '119358', '119359', '119360', '119361', '119362', '119368', '119364', '119365', '119366', '119367'],
    missingCorrelationIdScenarioId: '119363',
    redirectScenarioId: '119369',
  },
  {
    endpointPath: '/syncnsmptravelerprofiles',
    scenarioIds: ['119964', '119965', '119966', '119967', '119968', '119969', '119970', '119971', '119972', '119973', '119974', '119975', '119976', '119977', '119978', '119979', '119980', '119981', '119982', '119983', '119984', '119990', '119986', '119987', '119988', '119989'],
    missingCorrelationIdScenarioId: '119985',
    redirectScenarioId: '119991',
  },
  {
    endpointPath: '/syncdangerpayareas',
    scenarioIds: ['121208', '121209', '121210', '121211', '121212', '121213', '121214', '121215', '121216', '121217', '121218', '121219', '121220', '121221', '121222', '121223', '121224', '121225', '121226', '121227', '121228', '121234', '121230', '121231', '121232', '121233'],
    missingCorrelationIdScenarioId: '121229',
    redirectScenarioId: '121235',
  },
  {
    endpointPath: '/synccountriesandcities',
    scenarioIds: ['121238', '121239', '121240', '121241', '121242', '121243', '121244', '121245', '121246', '121247', '121248', '121249', '121250', '121251', '121252', '121253', '121254', '121255', '121256', '121257', '121258', '121264', '121260', '121261', '121262', '121263'],
    missingCorrelationIdScenarioId: '121259',
    redirectScenarioId: '121265',
  },
  {
    endpointPath: '/syncpopaymentsandinvoices',
    scenarioIds: ['121268', '121269', '121270', '121271', '121272', '121273', '121274', '121275', '121276', '121277', '121278', '121279', '121280', '121281', '121282', '121283', '121284', '121285', '121286', '121287', '121288', '121294', '121290', '121291', '121292', '121293'],
    missingCorrelationIdScenarioId: '121289',
    redirectScenarioId: '121295',
  },
  {
    endpointPath: '/syncporeceipts',
    scenarioIds: ['121298', '121299', '121300', '121301', '121302', '121303', '121304', '121305', '121306', '121307', '121308', '121309', '121310', '121311', '121312', '121313', '121314', '121315', '121316', '121317', '121318', '121324', '121320', '121321', '121322', '121323'],
    missingCorrelationIdScenarioId: '121319',
    redirectScenarioId: '121325',
  },
  {
    endpointPath: '/syncexchangerates',
    scenarioIds: ['121328', '121329', '121330', '121331', '121332', '121333', '121334', '121335', '121336', '121337', '121338', '121339', '121340', '121341', '121342', '121343', '121344', '121345', '121346', '121347', '121348', '121354', '121350', '121351', '121352', '121353'],
    missingCorrelationIdScenarioId: '121349',
    redirectScenarioId: '121355',
  },
  {
    endpointPath: '/syncawards',
    scenarioIds: ['122199', '122200', '122201', '122202', '122203', '122204', '122205', '122206', '122207', '122208', '122209', '122210', '122211', '122212', '122213', '122214', '122215', '122216', '122217', '122218', '122219', '122225', '122221', '122222', '122223', '122224'],
    missingCorrelationIdScenarioId: '122220',
    redirectScenarioId: '122226',
  },
  {
    endpointPath: '/syncexpenditureencumbrances',
    scenarioIds: ['122293', '122294', '122295', '122296', '122297', '122298', '122299', '122300',
      '122301', '122302', '122303', '122304', '122305', '122306', '122307',
      '122308', '122309', '122310', '122311', '122312', '122313', '122314', '122315', '122316', '122317', '122318'],
    missingCorrelationIdScenarioId: '122319',
    redirectScenarioId: '122320',
  },
  {
    endpointPath: '/syncworkerdata',
    scenarioIds: ['122430', '122431', '122432', '122433', '122434', '122435', '122436', '122437',
      '122438', '122439', '122440', '122441', '122442', '122443', '122444',
      '122445', '122446', '122447', '122448', '122449', '122450', '122456', '122452', '122453', '122454', '122455'],
    missingCorrelationIdScenarioId: '122451',
    redirectScenarioId: '122457',
  },
  {
    endpointPath: '/syncorganization',
    scenarioIds: ['122642', '122643', '122644', '122645', '122646', '122647', '122648', '122649',
      '122650', '122651', '122652', '122653', '122654', '122655', '122656',
      '122657', '122658', '122659', '122660', '122661', '122662', '122668', '122664', '122665', '122666', '122667'],
    missingCorrelationIdScenarioId: '122663',
    redirectScenarioId: '122669',
  },
  {
    endpointPath: '/synccustomfieldorgsetup',
    scenarioIds: ['123456', '123457', '123458', '123459', '123460', '123461', '123462', '123463', '123464', '123465', '123466', '123467', '123468', '123469', '123470', '123471', '123472', '123473', '123474', '123475', '123476', '123482', '123478', '123479', '123480', '123481'],
    missingCorrelationIdScenarioId: '123477',
    redirectScenarioId: '123483',
  },
  {
    endpointPath: '/syncpocreationstatus2concur',
    scenarioIds: ['124289', '124290', '124291', '124292', '124293', '124294', '124295', '124296', '124297', '124298', '124299', '124300', '124301', '124302', '124303', '124304', '124305', '124306', '124307', '124308', '124309', '124315', '124311', '124312', '124313', '124314'],
    missingCorrelationIdScenarioId: '124310',
    redirectScenarioId: '124316',
  },
  {
    endpointPath: '/syncprocurementservicecostsretrievalprimary',
    scenarioIds: ['124097', '124098', '124099', '124100', '124101', '124102', '124103', '124104', '124105', '124106', '124107', '124108', '124109', '124110', '124111', '124112', '124113', '124114', '124115', '124116', '124117', '124123', '124119', '124120', '124121', '124122'],
    missingCorrelationIdScenarioId: '124118',
    redirectScenarioId: '124124',
  },
  {
    endpointPath: '/syncprocurementservicecostsretrievalsecondary',
    scenarioIds: ['123163', '123164', '123165', '123166', '123167', '123168', '123169', '123170', '123171', '123172', '123173', '123174', '123175', '123176', '123177', '123178', '123179', '123180', '123181', '123182', '123183', '123189', '123185', '123186', '123187', '123188'],
    missingCorrelationIdScenarioId: '123184',
    redirectScenarioId: '123190',
  },
  {
    endpointPath: '/syncorgunitscvent',
    scenarioIds: ['124572', '124573', '124574', '124575', '124576', '124577', '124578', '124579', '124580', '124581', '124582', '124583', '124584', '124585', '124586', '124587', '124588', '124589', '124590', '124591', '124592', '124598', '124594', '124595', '124596', '124597'],
    missingCorrelationIdScenarioId: '124593',
    redirectScenarioId: '124599',
  },
  {
    endpointPath: '/syncgenericpositions',
    scenarioIds: ['124820', '124821', '124822', '124823', '124824', '124825', '124826', '124827', '124828', '124829', '124830', '124831', '124832', '124833', '124834', '124835', '124836', '124837', '124838', '124839', '124840', '124846', '124842', '124843', '124844', '124845'],
    missingCorrelationIdScenarioId: '124841',
    redirectScenarioId: '124847',
  },
  {
    endpointPath: '/syncprojects',
    scenarioIds: ['124897', '124898', '124899', '124900', '124901', '124902', '124903', '124904', '124905', '124906', '124907', '124908', '124909', '124910', '124911', '124912', '124913', '124914', '124915', '124916', '124917', '124923', '124919', '124920', '124921', '124922'],
    missingCorrelationIdScenarioId: '124918',
    redirectScenarioId: '124924',
  },
  {
    endpointPath: '/syncsecprojects',
    scenarioIds: ['124869', '124870', '124871', '124872', '124873', '124874', '124875', '124876', '124877', '124878', '124879', '124880', '124881', '124882', '124883', '124884', '124885', '124886', '124887', '124888', '124889', '124895', '124891', '124892', '124893', '124894'],
    missingCorrelationIdScenarioId: '124890',
    redirectScenarioId: '124896',
  },
  {
    endpointPath: '/synccountriesandcities',
    queryParameters: { targetSystem: 'spm', entity: 'cities' },
    scenarioIds: ['125062', '125063', '125064', '125065', '125066', '125067', '125068', '125069', '125070', '125071', '125072', '125073', '125074', '125075', '125076', '125077', '125078', '125079', '125080', '125081', '125082', '125088', '125084', '125085', '125086', '125087'],
    missingCorrelationIdScenarioId: '125083',
    redirectScenarioId: '125089',
  },
  {
    endpointPath: '/synccountriesandcities',
    queryParameters: { targetSystem: 'spm', entity: 'countries' },
    scenarioIds: ['125096', '125097', '125098', '125099', '125100', '125101', '125102', '125103', '125104', '125105', '125106', '125107', '125108', '125109', '125110', '125111', '125112', '125113', '125114', '125115', '125116', '125122', '125118', '125119', '125120', '125121'],
    missingCorrelationIdScenarioId: '125117',
    redirectScenarioId: '125123',
  },
  {
    endpointPath: '/syncprojectstasksawards2cvent',
    scenarioIds: ['125172', '125173', '125174', '125175', '125176', '125177', '125178', '125179', '125180', '125181', '125182', '125183', '125184', '125185', '125186', '125187', '125188', '125189', '125190', '125191', '125192', '125198', '125194', '125195', '125196', '125197'],
    missingCorrelationIdScenarioId: '125193',
    redirectScenarioId: '125199',
  },
  {
    endpointPath: '/traveltieback',
    scenarioIds: ['125370', '125371', '125372', '125373', '125374', '125375', '125376', '125377', '125378', '125379', '125380', '125381', '125382', '125383', '125384', '125385', '125386', '125387', '125388', '125389', '125390', '125396', '125392', '125393', '125394', '125395'],
    missingCorrelationIdScenarioId: '125391',
    redirectScenarioId: '125397',
    queryParameters: { action: 'flow1' }
  },
  {
    endpointPath: '/syncworkplans',
    scenarioIds: ['125445', '125446', '125447', '125448', '125449', '125450', '125451', '125452', '125453', '125454', '125455', '125456', '125457', '125458', '125459', '125460', '125461', '125462', '125463', '125464', '125465', '125471', '125467', '125468', '125469', '125470'],
    missingCorrelationIdScenarioId: '125466',
    redirectScenarioId: '125472',
  },
  {
    endpointPath: '/syncsecworkplans',
    scenarioIds: ['125417', '125418', '125419', '125420', '125421', '125422', '125423', '125424', '125425', '125426', '125427', '125428', '125429', '125430', '125431', '125432', '125433', '125434', '125435', '125436', '125437', '125443', '125439', '125440', '125441', '125442'],
    missingCorrelationIdScenarioId: '125438',
    redirectScenarioId: '125444',
  },
  {
    endpointPath: '/synccventcontacts',
    scenarioIds: ['125717', '125718', '125719', '125720', '125721', '125722', '125723', '125724', '125725', '125726', '125727', '125728', '125729', '125730', '125731', '125732', '125733', '125734', '125735', '125736', '125737', '125743', '125739', '125740', '125741', '125742'],
    missingCorrelationIdScenarioId: '125738',
    redirectScenarioId: '125744',
  }
];

function registerSuite(endpoints: SecurityEndpointDef[]) {
  const negativeAuthScenarios = getCompleteHeaderAuthScenarios();

  for (const ep of endpoints) {
    const idsForEnv = pickForEnvironment(ep.scenarioIds, ACTIVE_ENVIRONMENT);
    if (!idsForEnv || idsForEnv.length === 0) {
      test.describe.skip(`Endpoint: ${ep.endpointPath} (no scenarios to run for ${ACTIVE_ENVIRONMENT})`,
        () => { });
      continue;
    }

    const mapped = mapScenarioNamesToIds(idsForEnv, negativeAuthScenarios);
    const missingId = pickForEnvironment(ep.missingCorrelationIdScenarioId, ACTIVE_ENVIRONMENT);
    const redirectId = pickForEnvironment(ep.redirectScenarioId, ACTIVE_ENVIRONMENT);

    test.describe(`Endpoint: ${ep.endpointPath}`, () => {
      for (const headerScenario of mapped) {
        test.describe('Parameterized scenarios', () => {
          test.use({ headerScenario });
          

          test(`${headerScenario.name}${testCaseId(headerScenario.caseId)} for ${ep.endpointPath}`,
            async ({ apiClient, headersWithUniqueCorrelationId }) => {
              apiClient.papiBmsScheduler.clearHeaders().withHeaders(headersWithUniqueCorrelationId);

              const response = await apiClient.papiBmsScheduler.postSchedulerProxy(ep.endpointPath, ep.queryParameters);
              const body = await response.json();

              expect(response.status()).toBe(headerScenario.expectedStatus);
              expect(body).toMatchObject({ error: headerScenario.expectedError });
            });
        });
      }

      if (missingId) {
        test(`When "x-correlation-id" header is missing, then it should return 400 error${testCaseId(missingId)} for ${ep.endpointPath}`,
          async ({ apiClient }) => {
            apiClient.papiBmsScheduler
              .clearHeaders()
              .withHeaders(regularHeaderSet.validHeadersWithoutCorrelationId);

            const response = await apiClient.papiBmsScheduler.postSchedulerProxy(ep.endpointPath, ep.queryParameters);
            const body = await response.json();

            expect(response.status()).toBe(HttpStatusCode.BadRequest);
            expect(body).toMatchObject({
              errorType: BAD_REQUEST,
              detail: MISSING_CORRELATION_ID,
            });
          });
      }

      if (redirectId) {
        test(`HTTP→HTTPS redirect${testCaseId(redirectId)} for ${ep.endpointPath}`,
          async ({ apiClient }) => {
            const currentBaseUrl = apiClient.papiBmsScheduler.getBaseUrl();
            const httpBaseUrl = currentBaseUrl.replace(HTTPS, HTTP);
            apiClient.papiBmsScheduler.setBaseUrl(httpBaseUrl);

            const response = await apiClient.papiBmsScheduler.postSchedulerProxy(ep.endpointPath, ep.queryParameters);

            expect(response.status()).toBe(HttpStatusCode.MovedPermanently);
            expect(response.headers()['location']).toContain(HTTPS);
          });
      }
    });
  }
}


test.describe(
  'POST /wrapper/*', { tag: ['@v3', '@v4', '@security'] }, () => {
    registerSuite(endpoints);
  }
);
