import LeanVerify.Transitions
namespace LeanVerify
def maximaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= maximaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
