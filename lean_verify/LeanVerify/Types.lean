-- Grounded in genux (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def genuxUnitCostWei : Nat := 1
def genuxMaxCap : Nat := 10000
def genuxDecimals : Nat := 9
inductive GenuxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
