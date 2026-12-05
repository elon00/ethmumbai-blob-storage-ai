import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_blob_storage_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_blob_storage_aiMint ethmumbai_blob_storage_aiInit 2 (2 * ethmumbai_blob_storage_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_blob_storage_aiMint { ethmumbai_blob_storage_aiInit with locked := 2 } 1 ethmumbai_blob_storage_aiUnitCostWei = none := by decide
example : ethmumbai_blob_storage_aiAcceptOwner ethmumbai_blob_storage_aiInit 0 = none := by decide
end LeanVerify
