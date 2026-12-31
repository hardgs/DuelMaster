-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33250142, "Ultimate Flagship Ursatron", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if another Effect Monster is Special Summoned to your field (except during the Damage Step): You can add 1 \"Ursarctic\" or \"Drytron\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ursarctic", "drytron" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 of your banished \"Ursarctic\" or \"Drytron\" monsters; add it to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "ursarctic", "drytron" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
