import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_rwa_vault_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_rwa_vault_aiMint st amt val = none := by
  simp [hashkey_rwa_vault_aiMint, hLock]

theorem hashkey_rwa_vault_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_rwa_vault_aiUnitCostWei) : hashkey_rwa_vault_aiMint st amt val = none := by
  unfold hashkey_rwa_vault_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_rwa_vault_ai_zero_owner_rejected (st : ContractState) :
    hashkey_rwa_vault_aiAcceptOwner st 0 = none := by
  simp [hashkey_rwa_vault_aiAcceptOwner]
end LeanVerify
