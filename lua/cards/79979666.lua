-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79979666, "Elemental HERO Bubbleman", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Summoned: You can draw 2 cards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
