-- Grounded in multirisk-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def multirisk_lensUnitCostWei : Nat := 100000
def multirisk_lensMaxCap : Nat := 10000
def multirisk_lensDecimals : Nat := 18
inductive MultiriskLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
