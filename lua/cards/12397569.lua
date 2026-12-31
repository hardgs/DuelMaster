-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12397569, "Divine Domain Baatistina", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can send 1 \"Tistina\" monster from your Deck to your GY, then if your opponent controls 3 or more face-up cards, you can Special Summon 1 \"Crystal God Tistina\" from your hand or Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "crystal god tistina" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in your Field Zone is destroyed by your opponent's card effect: You can Special Summon 1 \"Tistina\" monster from your Deck or GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "tistina" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
