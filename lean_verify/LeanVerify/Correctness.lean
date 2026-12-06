import LeanVerify.Security
namespace LeanVerify
theorem uranus_cold_mirror_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : uranus_cold_mirrorMint st amt val = some st') :
    st'.totalSupply <= uranus_cold_mirrorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold uranus_cold_mirrorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem uranus_cold_mirror_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : uranus_cold_mirrorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold uranus_cold_mirrorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
