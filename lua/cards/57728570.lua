-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57728570, "Crush Card Virus", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 DARK monster with 1000 or less ATK; your opponent takes no damage until the end of the next turn after this card resolves, also, you look at your opponent's hand and all monsters they control, and if you do, destroy the monsters among them with 1500 or more ATK, then your opponent can dest",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "DARK", kind = "monster", atkMax = 1000 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", atkMin = 1500 }, n = { min = 1, max = 3 } } })
    end,
  }
end)
