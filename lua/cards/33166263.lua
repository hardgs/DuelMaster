-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33166263, "Hyperinvoked Aeon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is Fusion Summoned: You can banish cards from the field and/or GYs, up to the number of monsters used as material, then if you used 3 or more materials, you can look at your opponent's Extra Deck and banish up to 3 cards from it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 3 } } })
    end,
  }
end)
