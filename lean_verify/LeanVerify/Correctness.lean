import LeanVerify.Security
namespace LeanVerify
theorem maxima_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : maximaMint st amt val = some st') :
    st'.totalSupply <= maximaMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold maximaMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem maxima_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : maximaMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold maximaMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
