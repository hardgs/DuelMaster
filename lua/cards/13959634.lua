-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13959634, "Moulinglacia the Elemental Lord", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: Discard 2 random cards from your opponent's hand (or their entire hand, if less than 2).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 2, filter = {} })
    end,
  }
end)
