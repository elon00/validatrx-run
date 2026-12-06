import LeanVerify.Transitions
namespace LeanVerify
def validatrx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= validatrx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
