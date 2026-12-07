import LeanVerify.Transitions
namespace LeanVerify
def gustatory_taste_samplerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gustatory_taste_samplerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
