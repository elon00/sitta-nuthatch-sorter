import LeanVerify.Security
namespace LeanVerify
theorem sitta_nuthatch_sorter_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : sitta_nuthatch_sorterMint st amt val = some st') :
    st'.totalSupply <= sitta_nuthatch_sorterMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold sitta_nuthatch_sorterMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem sitta_nuthatch_sorter_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : sitta_nuthatch_sorterMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold sitta_nuthatch_sorterMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
