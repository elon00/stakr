import LeanVerify.Transitions
namespace LeanVerify
def stakrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stakrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
