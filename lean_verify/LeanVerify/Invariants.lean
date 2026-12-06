import LeanVerify.Transitions
namespace LeanVerify
def croatia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= croatia_sovereign_aiQuotaCap
end LeanVerify
