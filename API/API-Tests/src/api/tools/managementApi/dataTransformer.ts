export class DataTransformer {
  static transformPointcut(pointcut, assetId: string) {
    const methods = pointcut.methodRegex.split('|');
    return methods.map(method => ({
      assetId: assetId,
      methodRegex: method.trim(),
      uriTemplateRegex: pointcut.uriTemplateRegex
    }));
  }

  static transformPolicies(policies) {
    return policies.map(policy => {
      if (policy.pointcutData === null && !policy.disabled) {
        return {
          assetId: policy.assetId,
          methodRegex: 'All',
          uriTemplateRegex: 'All'
        };
      } else if (policy.pointcutData) {
        return policy.pointcutData.flatMap(pointcut => this.transformPointcut(pointcut, policy.assetId));
      } else {
        return [];
      }
    }).flat();
  }
}