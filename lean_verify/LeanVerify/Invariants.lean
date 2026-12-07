import LeanVerify.Transitions
namespace LeanVerify
def cerberus_trio_authenticatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cerberus_trio_authenticatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
