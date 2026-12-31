-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60627999, "Sanguine Swamp", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control any other Spell or Trap Cards, destroy this card. Face-down Spell and Trap Cards cannot be activated. Destroy this card during your 2nd Standby Phase after activation.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
