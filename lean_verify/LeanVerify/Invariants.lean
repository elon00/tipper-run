import LeanVerify.Transitions
namespace LeanVerify
def tipper_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tipper_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
