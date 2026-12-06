-- Grounded in uranus-cold-mirror (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def uranus_cold_mirrorUnitCostWei : Nat := 100000
def uranus_cold_mirrorMaxCap : Nat := 10000
def uranus_cold_mirrorDecimals : Nat := 18
inductive UranusColdMirrorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
