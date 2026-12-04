import LeanVerify.Correctness
namespace LeanVerify
def flamegasInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flamegasMint flamegasInit 2 (2 * flamegasUnitCostWei)).isSome = true := by decide
example : flamegasMint { flamegasInit with locked := 2 } 1 flamegasUnitCostWei = none := by decide
example : flamegasAcceptOwner flamegasInit 0 = none := by decide
end LeanVerify
