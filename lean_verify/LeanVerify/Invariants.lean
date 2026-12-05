import LeanVerify.Transitions
namespace LeanVerify
def martin_luther_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= martin_luther_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
