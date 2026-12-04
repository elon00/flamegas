-- Grounded in flamegas (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flamegasUnitCostWei : Nat := 100000
def flamegasMaxCap : Nat := 10000
def flamegasDecimals : Nat := 18
inductive FlamegasErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
