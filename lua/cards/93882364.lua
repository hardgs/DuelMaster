-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93882364, "Genex Worker", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Tribute this card to Special Summon 1 \"Genex\" monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
