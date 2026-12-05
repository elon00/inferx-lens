import LeanVerify.Transitions
namespace LeanVerify
def inferx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= inferx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
