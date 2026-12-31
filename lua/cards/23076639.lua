-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23076639, "Gazelle the King of Mythical Claws", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 Level 5 Fiend monster or 1 \"Chimera Fusion\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "chimera fusion" }, race = "Fiend", kind = "monster", level = 5, isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as material for a Fusion Summon: You can add 1 Illusion monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Illusion", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
