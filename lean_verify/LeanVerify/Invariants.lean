import LeanVerify.Transitions
namespace LeanVerify
def blobstore_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blobstore_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
