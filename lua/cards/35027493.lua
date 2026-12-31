-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35027493, "Deck Devastation Virus", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 DARK monster with 2000 or more ATK; look at your opponent's hand, all monsters they control, and all cards they draw until the end of their 3rd turn after this card's activation, and destroy all those monsters with 1500 or less ATK.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "DARK", kind = "monster", atkMin = 2000 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", atkMax = 1500 }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
