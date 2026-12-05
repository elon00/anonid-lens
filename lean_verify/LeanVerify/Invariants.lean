import LeanVerify.Transitions
namespace LeanVerify
def anonid_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anonid_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
