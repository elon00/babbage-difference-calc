import LeanVerify.Invariants
namespace LeanVerify
theorem babbage_difference_calc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : babbage_difference_calcMint st amt val = none := by
  simp [babbage_difference_calcMint, hLock]

theorem babbage_difference_calc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * babbage_difference_calcUnitCostWei) : babbage_difference_calcMint st amt val = none := by
  unfold babbage_difference_calcMint
  simp [Nat.not_le_of_lt hUnder]

theorem babbage_difference_calc_zero_owner_rejected (st : ContractState) :
    babbage_difference_calcAcceptOwner st 0 = none := by
  simp [babbage_difference_calcAcceptOwner]
end LeanVerify
