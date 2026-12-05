import LeanVerify.Transitions
namespace LeanVerify
def glenn_t_seaborg_aiCurvePrice (supply : Nat) : Nat :=
  glenn_t_seaborg_aiInitialPrice + glenn_t_seaborg_aiSlope * supply
end LeanVerify
