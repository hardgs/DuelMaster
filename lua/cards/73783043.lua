-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73783043, "R-Genex Accelerator", function(c)
  c:ignition{
    range = { "monster" },
    description = "When a \"Genex\" monster is added from your Deck to your hand, you can reveal that monster to Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
