import LeanVerify.Transitions
namespace LeanVerify
def saint_vincent_grenadines_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= saint_vincent_grenadines_sovereign_aiQuotaCap
end LeanVerify
