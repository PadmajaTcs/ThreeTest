import { INVALID } from '@data/constant-messages';
import { pageAndPageSizeParameter } from '@data/parameters';
import { CostCenterAndFundsParameters } from '@interfaces/CostCenterAndFunds';

const validProjectReferenceId = 'AFAGO2220432';
const validWorkplanTaskNumber = '1.1';
const validGrantReferenceId = '71098';
const validCostCenterReferenceId = '12301_AF_AGO';
const validGrantName = '71098 - VCS S GAVI PREP READ COVID19 (10/12/2020-31/12/2022)';
const validWorkplanTaskName = '1.1 POB131-CapBuilg22 -';
const validProjectName = 'AFAGO POLIO BASE 2022';
const validCostCenterName = 'Angola';

export const validProjectReferenceIdParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  projectReferenceId: validProjectReferenceId,
};

export const validWorkplanTaskNumberParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  workplanTaskNumber: validWorkplanTaskNumber,
};

export const validGrantReferenceIdParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  grantReferenceId: validGrantReferenceId,
};

export const validCostCenterReferenceIdParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  costCenterReferenceId: validCostCenterReferenceId,
};

export const validGrantNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  grantName: validGrantName,
};

export const validWorkplanTaskNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  workplanTaskName: validWorkplanTaskName,
};

export const validProjectNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  projectName: validProjectName,
};

export const validCostCenterNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  costCenterName: validCostCenterName,
};

export const validWorkplanTaskNumberAndWorkplanTaskNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  workplanTaskNumber: validWorkplanTaskNumber,
  workplanTaskName: validWorkplanTaskName,
};

export const validGrantReferenceIdAndGrantNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  grantReferenceId: validGrantReferenceId,
  grantName: validGrantName,
};

export const allValidParameters: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  ...validProjectReferenceIdParameter,
  ...validWorkplanTaskNumberParameter,
  ...validGrantReferenceIdParameter,
  ...validCostCenterReferenceIdParameter,
  ...validGrantNameParameter,
  ...validWorkplanTaskNameParameter,
  ...validProjectNameParameter,
  ...validCostCenterNameParameter,
};

export const invalidProjectReferenceIdParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  projectReferenceId: INVALID,
};

export const invalidWorkplanTaskNumberParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  workplanTaskNumber: INVALID,
};

export const invalidGrantReferenceIdParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  grantReferenceId: INVALID,
};

export const invalidCostCenterReferenceIdParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  costCenterReferenceId: INVALID,
};

export const invalidGrantNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  grantName: INVALID,
};

export const invalidWorkplanTaskNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  workplanTaskName: INVALID,
};

export const invalidProjectNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  projectName: INVALID,
};

export const invalidCostCenterNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  costCenterName: INVALID,
};

export const invalidWorkplanTaskNumberAndWorkplanTaskNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  workplanTaskNumber: INVALID,
  workplanTaskName: INVALID,
};

export const invalidWorkplanTaskNumberAndValidWorkplanTaskNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  workplanTaskNumber: INVALID,
  workplanTaskName: validWorkplanTaskName,
};

export const validWorkplanTaskNumberAndInvalidWorkplanTaskNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  workplanTaskNumber: validWorkplanTaskNumber,
  workplanTaskName: INVALID,
};

export const invalidGrantReferenceIdAndGrantNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  grantReferenceId: INVALID,
  grantName: INVALID,
};

export const invalidGrantReferenceIdAndValidGrantNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  grantReferenceId: INVALID,
  grantName: validGrantName,
};

export const validGrantReferenceIdAndInvalidGrantNameParameter: CostCenterAndFundsParameters = {
  ...pageAndPageSizeParameter,
  grantReferenceId: validGrantReferenceId,
  grantName: INVALID,
};