import LeanVerify.Correctness
namespace LeanVerify
def uranus_cold_mirrorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (uranus_cold_mirrorMint uranus_cold_mirrorInit 2 (2 * uranus_cold_mirrorUnitCostWei)).isSome = true := by decide
example : uranus_cold_mirrorMint { uranus_cold_mirrorInit with locked := 2 } 1 uranus_cold_mirrorUnitCostWei = none := by decide
example : uranus_cold_mirrorAcceptOwner uranus_cold_mirrorInit 0 = none := by decide
end LeanVerify
