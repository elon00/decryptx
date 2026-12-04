-- Grounded in decryptx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def decryptxUnitCostWei : Nat := 100000
def decryptxMaxCap : Nat := 10000
def decryptxDecimals : Nat := 18
inductive DecryptxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
