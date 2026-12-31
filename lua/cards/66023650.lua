-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66023650, "Folgo, Justice Fur Hire", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can Special Summon 1 monster \"Fur Hire\" with a different Type from the 3 monsters used for the Link Summon, from your Deck in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fur hire" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a card(s) your opponent controls is destroyed by battle or card effect: You can draw 1 card, then if you control 3 or more monsters \"Fur Hire\" with different names, draw 2 additional cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
