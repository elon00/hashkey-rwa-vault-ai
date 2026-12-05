-- Grounded in hashkey-rwa-vault-ai (contracts/HKRWAProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_rwa_vault_aiUnitCostWei : Nat := 100000
def hashkey_rwa_vault_aiMaxCap : Nat := 10000
def hashkey_rwa_vault_aiDecimals : Nat := 9
inductive HashkeyRwaVaultAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
