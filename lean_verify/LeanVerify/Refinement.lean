import LeanVerify.Correctness
namespace LeanVerify
def babbage_difference_calcInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (babbage_difference_calcMint babbage_difference_calcInit 2 (2 * babbage_difference_calcUnitCostWei)).isSome = true := by decide
example : babbage_difference_calcMint { babbage_difference_calcInit with locked := 2 } 1 babbage_difference_calcUnitCostWei = none := by decide
example : babbage_difference_calcAcceptOwner babbage_difference_calcInit 0 = none := by decide
end LeanVerify
