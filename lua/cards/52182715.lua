-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52182715, "Green Duston", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card on the field is destroyed: The controller targets 1 Spell/Trap Card they control; return that target to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
