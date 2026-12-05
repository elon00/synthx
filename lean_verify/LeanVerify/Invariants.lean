import LeanVerify.Transitions
namespace LeanVerify
def synthxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= synthxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
