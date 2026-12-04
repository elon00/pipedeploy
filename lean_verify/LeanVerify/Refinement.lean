import LeanVerify.Correctness
namespace LeanVerify
def pipedeployInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pipedeployMint pipedeployInit 2 (2 * pipedeployUnitCostWei)).isSome = true := by decide
example : pipedeployMint { pipedeployInit with locked := 2 } 1 pipedeployUnitCostWei = none := by decide
example : pipedeployAcceptOwner pipedeployInit 0 = none := by decide
end LeanVerify
