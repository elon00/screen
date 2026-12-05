-- Grounded in screen (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def screenUnitCostWei : Nat := 1
def screenMaxCap : Nat := 10000
def screenDecimals : Nat := 9
inductive ScreenErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
