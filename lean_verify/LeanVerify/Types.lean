-- Grounded in omnix (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def omnixUnitCostWei : Nat := 1
def omnixMaxCap : Nat := 10000
def omnixDecimals : Nat := 9
inductive OmnixErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
