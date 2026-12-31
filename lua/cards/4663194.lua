-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4663194, "Dark City at Midnight", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time you Special Summon a Level 8 or higher \"Destiny HERO\" monster(s): Warrior monsters you control gain 300 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Warrior", kind = "monster" }, n = { min = 1, max = 1 } }, atk = 300, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase, if this card was activated this turn: You can add 1 \"Destiny HERO\" monster or 1 card that mentions a \"Destiny HERO\" monster by name from your Deck to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "destiny hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed: You can Special Summon 1 \"Destiny HERO\" monster from your Deck (this is treated as a Special Summon with \"Clock Tower Prison\").",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "destiny hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "clock tower prison" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
