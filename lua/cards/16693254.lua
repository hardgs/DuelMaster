-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16693254, "Gishki Avance", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can choose 1 \"Gishki\" monster from your Deck and place it on top of your Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
