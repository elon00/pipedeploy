import LeanVerify.Invariants
namespace LeanVerify
theorem pipedeploy_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pipedeployMint st amt val = none := by
  simp [pipedeployMint, hLock]

theorem pipedeploy_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pipedeployUnitCostWei) : pipedeployMint st amt val = none := by
  unfold pipedeployMint
  simp [Nat.not_le_of_lt hUnder]

theorem pipedeploy_zero_owner_rejected (st : ContractState) :
    pipedeployAcceptOwner st 0 = none := by
  simp [pipedeployAcceptOwner]
end LeanVerify
