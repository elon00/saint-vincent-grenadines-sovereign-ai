import LeanVerify.Correctness
namespace LeanVerify
def saint_vincent_grenadines_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (saint_vincent_grenadines_sovereign_aiExecute saint_vincent_grenadines_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : saint_vincent_grenadines_sovereign_aiExecute saint_vincent_grenadines_sovereign_aiInitNode 101 5 false = none := by decide
example : saint_vincent_grenadines_sovereign_aiExecute { saint_vincent_grenadines_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
