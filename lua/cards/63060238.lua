-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63060238, "Elemental HERO Blazeman", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Polymerization\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your Main Phase: You can activate this effect; you cannot Special Summon monsters for the rest of this turn, except Fusion Monsters, also send 1 \"Elemental HERO\" monster from your Deck to the GY, except \"Elemental HERO Blazeman\", and if you do, this card's Attribute and ATK/DEF become the sam",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "elemental hero" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
