import LeanVerify.Transitions
namespace LeanVerify
def delphinus_sonar_discoverySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= delphinus_sonar_discoveryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
