-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47150851, "Guardian Grarl", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Summoned unless you control a face-up \"Gravity Axe - Grarl\". If this is the only card in your hand, you can Special Summon it (from your hand).",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
