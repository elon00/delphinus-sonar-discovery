-- Grounded in delphinus-sonar-discovery (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def delphinus_sonar_discoveryUnitCostWei : Nat := 100000
def delphinus_sonar_discoveryMaxCap : Nat := 10000
def delphinus_sonar_discoveryDecimals : Nat := 18
inductive DelphinusSonarDiscoveryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
