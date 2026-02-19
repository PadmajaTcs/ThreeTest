import { HeaderScenario } from '@interfaces/Scenarios';

/**
 * Maps a list of scenario names to their corresponding IDs.
 *
 * This function takes an array of IDs and a scenarios array, mapping each ID to a scenario.
 * Each scenario is extended to include its corresponding ID.
 *
 * **Important:** The order of IDs in the `ids` array must match the order of scenarios in the `scenarios` array.
 * If the number of IDs does not match the number of scenarios, an error is thrown.
 *
 * @param {string[]} ids - An array of unique IDs to be assigned to each scenario. The order of IDs must match the order of scenarios.
 * @param {HeaderScenario[]} scenarios - An array of scenarios to be mapped to the IDs.
 * @returns {(HeaderScenario & { id: string })[]} An array of scenarios each with an assigned ID.
 * @throws {Error} If the number of IDs does not match the number of scenarios.
 *
 * @example
 * const scenarioIds = ['id1', 'id2', 'id3'];
 * const scenarios = getCompleteHeaderAuthScenarios();
 * const mappedScenarios = mapScenarioNamesToIds(scenarioIds, scenarios);
 * // Mapped scenarios now have their corresponding IDs assigned.
 */
export function mapScenarioNamesToIds(ids: string[],
  scenarios: HeaderScenario[]): (HeaderScenario & { caseId: string })[] {
  if (ids.length !== scenarios.length) {
    throw new Error(`[mapScenarioNamesToIds] Mismatch: ${ids.length} ids vs ${scenarios.length} scenarios`);
  }

  return scenarios.map((scenario, index) => ({
    ...scenario,
    caseId: ids[index],
  }));
}