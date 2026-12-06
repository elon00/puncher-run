import LeanVerify.Transitions
namespace LeanVerify
def puncher_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= puncher_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
