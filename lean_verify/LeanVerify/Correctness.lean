import LeanVerify.Security
namespace LeanVerify
theorem pangolin_scaled_shield_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pangolin_scaled_shieldMint st amt val = some st') :
    st'.totalSupply <= pangolin_scaled_shieldMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pangolin_scaled_shieldMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pangolin_scaled_shield_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pangolin_scaled_shieldMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pangolin_scaled_shieldMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
