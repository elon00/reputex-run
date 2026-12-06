import LeanVerify.Transitions
namespace LeanVerify
def reputex_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= reputex_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
