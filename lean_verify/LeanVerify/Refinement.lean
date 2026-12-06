import LeanVerify.Correctness
namespace LeanVerify
def subrahmanyan_chandrasekhar_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (subrahmanyan_chandrasekhar_aiDisburse subrahmanyan_chandrasekhar_aiInitReserve 7 200).isSome = true := by decide
example : subrahmanyan_chandrasekhar_aiDisburse subrahmanyan_chandrasekhar_aiInitReserve 9 200 = none := by decide
example : subrahmanyan_chandrasekhar_aiDisburse subrahmanyan_chandrasekhar_aiInitReserve 7 600 = none := by decide
end LeanVerify
