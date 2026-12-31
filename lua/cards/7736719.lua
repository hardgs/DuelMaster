-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7736719, "Vortex Trooper", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can shuffle 2 cards from your hand into the Deck, then draw 2 cards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 2, max = 2 } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "If this card is destroyed: Draw 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
