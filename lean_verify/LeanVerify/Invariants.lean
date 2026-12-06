import LeanVerify.Transitions
namespace LeanVerify
def uranus_cold_mirrorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= uranus_cold_mirrorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
