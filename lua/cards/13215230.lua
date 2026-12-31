-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13215230, "Dream Clown", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is changed from Attack Position to face-up Defense Position, select 1 monster your opponent controls and destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
