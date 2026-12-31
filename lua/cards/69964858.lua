-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69964858, "Witchcrafter Pupils", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main or Battle Phase (Quick Effect): You can activate 1 of these effects; \u{25cf} Add 1 \"Witchcrafter\" Spell from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "witchcrafter" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your End Phase: You can return 1 of your banished \"Witchcrafter\" cards to the GY.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
