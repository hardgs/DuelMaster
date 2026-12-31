-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34572613, "Myutant Evolution Lab", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can Special Summon 1 of your Level 4 or lower \"Myutant\" monsters from your hand or that is banished. \"Myutant\" monsters you control gain 100 ATK for each of your banished \"Myutant\" cards with different names.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "banished", "hand" }, filter = { names = { "myutant" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "myutant" }, kind = "monster" }, n = { min = 1, max = 1 } }, atk = 100, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can place 1 \"Myutant\" monster from your hand on the bottom of the Deck, and if you do, draw 1 card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "myutant" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "bottom" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
