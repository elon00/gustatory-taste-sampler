-- Grounded in gustatory-taste-sampler (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gustatory_taste_samplerUnitCostWei : Nat := 100000
def gustatory_taste_samplerMaxCap : Nat := 10000
def gustatory_taste_samplerDecimals : Nat := 18
inductive GustatoryTasteSamplerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
