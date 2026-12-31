-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61613388, "U.A. Turnover Tactics", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control 2 or more \"U.A.\" monsters with different names: Shuffle as many monsters on the field as possible into the Deck, then Special Summon \"U.A.\" monsters from your Deck that have different names from each other, up to the number of cards shuffled into your Main Deck, but those monsters can",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
