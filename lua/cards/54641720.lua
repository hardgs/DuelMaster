-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54641720, "Destiny HERO - Dreadnought Master", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add 2 cards from your Deck to your hand, that are \"Destiny HERO\" monsters and/or mention a \"Destiny HERO\" monster by name.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = {}, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
end)
