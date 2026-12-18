-- Solution 2.1
#check (4 + 5 : Nat)
#eval 4 + 5
#check (4 + 5 = 9)

-- Solution 2.2
def addTwoCB (n : Nat) : Nat := n + 2
#eval addTwoCB 7
example : addTwoCB 7 = 9 := by
  rfl

-- Solution 2.3
example : 12 = 12 := Eq.refl 12
example : 12 = 12 := by
  rfl
