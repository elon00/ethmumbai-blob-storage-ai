import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_blob_storage_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_blob_storage_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
