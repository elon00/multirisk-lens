import LeanVerify.Invariants
namespace LeanVerify
theorem multirisk_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : multirisk_lensMint st amt val = none := by
  simp [multirisk_lensMint, hLock]

theorem multirisk_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * multirisk_lensUnitCostWei) : multirisk_lensMint st amt val = none := by
  unfold multirisk_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem multirisk_lens_zero_owner_rejected (st : ContractState) :
    multirisk_lensAcceptOwner st 0 = none := by
  simp [multirisk_lensAcceptOwner]
end LeanVerify
