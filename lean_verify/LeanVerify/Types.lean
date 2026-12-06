-- Grounded in babbage-difference-calc (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def babbage_difference_calcUnitCostWei : Nat := 100000
def babbage_difference_calcMaxCap : Nat := 10000
def babbage_difference_calcDecimals : Nat := 18
inductive BabbageDifferenceCalcErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
