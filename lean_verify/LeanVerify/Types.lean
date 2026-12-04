-- Grounded in pipedeploy (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pipedeployUnitCostWei : Nat := 100000
def pipedeployMaxCap : Nat := 10000
def pipedeployDecimals : Nat := 18
inductive PipedeployErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
