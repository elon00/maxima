-- Grounded in maxima (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def maximaUnitCostWei : Nat := 1
def maximaMaxCap : Nat := 10000
def maximaDecimals : Nat := 9
inductive MaximaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
