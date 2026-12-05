import LeanVerify.Transitions
namespace LeanVerify
def hashkey_rwa_vault_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_rwa_vault_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
