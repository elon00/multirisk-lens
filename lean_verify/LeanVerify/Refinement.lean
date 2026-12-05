import LeanVerify.Correctness
namespace LeanVerify
def multirisk_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (multirisk_lensMint multirisk_lensInit 2 (2 * multirisk_lensUnitCostWei)).isSome = true := by decide
example : multirisk_lensMint { multirisk_lensInit with locked := 2 } 1 multirisk_lensUnitCostWei = none := by decide
example : multirisk_lensAcceptOwner multirisk_lensInit 0 = none := by decide
end LeanVerify
