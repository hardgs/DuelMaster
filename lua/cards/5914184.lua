-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5914184, "Double Payback", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when you take 1000 or more damage from your opponent's card effect: Place 1 Payback Counter on this card for every 1000 damage you took.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Payback", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the End Phase of your opponent's next turn: Destroy this card, and if you do, inflict 2000 damage to your opponent for each Payback Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 2000, who = "opponent" })
    end,
  }
end)
