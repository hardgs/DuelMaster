-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55624610, "Scrap Hunter", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Destroy it and send 1 Tuner monster from your Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
