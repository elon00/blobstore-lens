-- Grounded in blobstore-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blobstore_lensUnitCostWei : Nat := 100000
def blobstore_lensMaxCap : Nat := 10000
def blobstore_lensDecimals : Nat := 18
inductive BlobstoreLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
