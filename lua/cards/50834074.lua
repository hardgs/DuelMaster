-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50834074, "Kaitoptera", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can add 1 \"Polymerization\" from your Deck to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    description = "If this card is banished: You can Special Summon it, then you can add 1 \"Polymerization\" from your GY to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
