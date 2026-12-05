-- Grounded in ethmumbai-blob-storage-ai (contracts/EMBLOBProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_blob_storage_aiUnitCostWei : Nat := 100000
def ethmumbai_blob_storage_aiMaxCap : Nat := 10000
def ethmumbai_blob_storage_aiDecimals : Nat := 9
inductive EthmumbaiBlobStorageAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
