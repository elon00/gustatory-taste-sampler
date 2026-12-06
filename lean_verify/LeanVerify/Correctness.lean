import LeanVerify.Security
namespace LeanVerify
theorem gustatory_taste_sampler_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : gustatory_taste_samplerMint st amt val = some st') :
    st'.totalSupply <= gustatory_taste_samplerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold gustatory_taste_samplerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem gustatory_taste_sampler_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : gustatory_taste_samplerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold gustatory_taste_samplerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
