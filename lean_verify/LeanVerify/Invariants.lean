import LeanVerify.Transitions
namespace LeanVerify
def multirisk_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= multirisk_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
