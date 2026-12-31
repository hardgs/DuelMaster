-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26311506, "The Legendary Insect Queen", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add up to 2 cards that mention \"Dark Time Wizard\" from your GY and/or banishment to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
