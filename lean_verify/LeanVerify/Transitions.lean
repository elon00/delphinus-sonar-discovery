import LeanVerify.State
namespace LeanVerify
def delphinus_sonar_discoveryMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * delphinus_sonar_discoveryUnitCostWei then none
  else if st.totalSupply + amount > delphinus_sonar_discoveryMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def delphinus_sonar_discoveryAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
