-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32919136, "Falling Down", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card by targeting an opponent's monster; equip this card to it. Take control of it. Destroy this card unless you control an \"Archfiend\" card. During each of your opponent's Standby Phases: You take 800 damage.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 800, who = "me" })
    end,
  }
end)
