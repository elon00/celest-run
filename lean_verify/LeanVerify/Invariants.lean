import LeanVerify.Transitions
namespace LeanVerify
def celest_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= celest_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
