import LeanVerify.Security
namespace LeanVerify
theorem babbage_difference_calc_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : babbage_difference_calcMint st amt val = some st') :
    st'.totalSupply <= babbage_difference_calcMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold babbage_difference_calcMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem babbage_difference_calc_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : babbage_difference_calcMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold babbage_difference_calcMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
