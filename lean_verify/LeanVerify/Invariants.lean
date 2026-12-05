import LeanVerify.Transitions
namespace LeanVerify
def peter_shor_aiCurvePrice (supply : Nat) : Nat :=
  peter_shor_aiInitialPrice + peter_shor_aiSlope * supply
end LeanVerify
