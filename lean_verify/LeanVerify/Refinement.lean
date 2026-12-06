import LeanVerify.Correctness
namespace LeanVerify
def gustatory_taste_samplerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gustatory_taste_samplerMint gustatory_taste_samplerInit 2 (2 * gustatory_taste_samplerUnitCostWei)).isSome = true := by decide
example : gustatory_taste_samplerMint { gustatory_taste_samplerInit with locked := 2 } 1 gustatory_taste_samplerUnitCostWei = none := by decide
example : gustatory_taste_samplerAcceptOwner gustatory_taste_samplerInit 0 = none := by decide
end LeanVerify
