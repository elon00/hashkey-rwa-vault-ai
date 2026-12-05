import LeanVerify.Correctness
namespace LeanVerify
def hashkey_rwa_vault_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_rwa_vault_aiMint hashkey_rwa_vault_aiInit 2 (2 * hashkey_rwa_vault_aiUnitCostWei)).isSome = true := by decide
example : hashkey_rwa_vault_aiMint { hashkey_rwa_vault_aiInit with locked := 2 } 1 hashkey_rwa_vault_aiUnitCostWei = none := by decide
example : hashkey_rwa_vault_aiAcceptOwner hashkey_rwa_vault_aiInit 0 = none := by decide
end LeanVerify
