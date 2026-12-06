import LeanVerify.Correctness
namespace LeanVerify
def delphinus_sonar_discoveryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (delphinus_sonar_discoveryMint delphinus_sonar_discoveryInit 2 (2 * delphinus_sonar_discoveryUnitCostWei)).isSome = true := by decide
example : delphinus_sonar_discoveryMint { delphinus_sonar_discoveryInit with locked := 2 } 1 delphinus_sonar_discoveryUnitCostWei = none := by decide
example : delphinus_sonar_discoveryAcceptOwner delphinus_sonar_discoveryInit 0 = none := by decide
end LeanVerify
