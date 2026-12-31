-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92379223, "El Dorado Adelantado", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control an \"Eldlich\" monster: Activate 1 of these effects; \u{25cf} Shuffle 3 of your banished \"Eldlixir\" Spells/Traps with different names into your Deck, and if you do, destroy all cards on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
