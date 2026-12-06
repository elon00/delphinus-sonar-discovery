import LeanVerify.Invariants
namespace LeanVerify
theorem delphinus_sonar_discovery_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : delphinus_sonar_discoveryMint st amt val = none := by
  simp [delphinus_sonar_discoveryMint, hLock]

theorem delphinus_sonar_discovery_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * delphinus_sonar_discoveryUnitCostWei) : delphinus_sonar_discoveryMint st amt val = none := by
  unfold delphinus_sonar_discoveryMint
  simp [Nat.not_le_of_lt hUnder]

theorem delphinus_sonar_discovery_zero_owner_rejected (st : ContractState) :
    delphinus_sonar_discoveryAcceptOwner st 0 = none := by
  simp [delphinus_sonar_discoveryAcceptOwner]
end LeanVerify
