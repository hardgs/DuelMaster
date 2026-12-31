-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18807109, "Spellbinding Circle", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by targeting 1 monster your opponent controls; it cannot attack or change its battle position. When that monster is destroyed, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
