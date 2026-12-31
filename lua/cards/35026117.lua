-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35026117, "Labyrinth Heavy Tank", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can place 1 of your \"Sanga of the Thunder\", \"Kazejin\", or \"Suijin\" that is banished, or in your hand or Deck, face-up in your Spell & Trap Zone as a Continuous Spell, then, if you control a \"Labyrinth Wall\" card, you can destroy 1 monster your opponent controls.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "placeSpell", sel = { t = "search", who = "me", where = { "deck", "banished", "hand" }, filter = { names = { "sanga of the thunder", "kazejin", "suijin" }, race = "Thunder", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
