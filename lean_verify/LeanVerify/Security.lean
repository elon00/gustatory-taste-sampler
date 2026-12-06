import LeanVerify.Invariants
namespace LeanVerify
theorem gustatory_taste_sampler_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gustatory_taste_samplerMint st amt val = none := by
  simp [gustatory_taste_samplerMint, hLock]

theorem gustatory_taste_sampler_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gustatory_taste_samplerUnitCostWei) : gustatory_taste_samplerMint st amt val = none := by
  unfold gustatory_taste_samplerMint
  simp [Nat.not_le_of_lt hUnder]

theorem gustatory_taste_sampler_zero_owner_rejected (st : ContractState) :
    gustatory_taste_samplerAcceptOwner st 0 = none := by
  simp [gustatory_taste_samplerAcceptOwner]
end LeanVerify
