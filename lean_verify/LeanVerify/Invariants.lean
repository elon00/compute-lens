import LeanVerify.Transitions
namespace LeanVerify
def compute_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compute_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
