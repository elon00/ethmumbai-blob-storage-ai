import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_blob_storage_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_blob_storage_aiMint st amt val = none := by
  simp [ethmumbai_blob_storage_aiMint, hLock]

theorem ethmumbai_blob_storage_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_blob_storage_aiUnitCostWei) : ethmumbai_blob_storage_aiMint st amt val = none := by
  unfold ethmumbai_blob_storage_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_blob_storage_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_blob_storage_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_blob_storage_aiAcceptOwner]
end LeanVerify
