import LeanVerify.Invariants
namespace LeanVerify
theorem uranus_cold_mirror_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : uranus_cold_mirrorMint st amt val = none := by
  simp [uranus_cold_mirrorMint, hLock]

theorem uranus_cold_mirror_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * uranus_cold_mirrorUnitCostWei) : uranus_cold_mirrorMint st amt val = none := by
  unfold uranus_cold_mirrorMint
  simp [Nat.not_le_of_lt hUnder]

theorem uranus_cold_mirror_zero_owner_rejected (st : ContractState) :
    uranus_cold_mirrorAcceptOwner st 0 = none := by
  simp [uranus_cold_mirrorAcceptOwner]
end LeanVerify
