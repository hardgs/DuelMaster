-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72978038, "Raise Moon - The City that Never Sleeps", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can activate 1 of these effects; \u{25cf} Place 1 card from your hand on the top or bottom of the Deck, then draw 1 card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If you control a Spellcaster \"Raise Moon\" Xyz Monster: Draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase: Shuffle all \"Raise Moon\" cards from your GY and banishment into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "banished", filter = { names = { "raise moon" } }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
