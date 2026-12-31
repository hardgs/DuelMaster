-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96914272, "Egotistical Ape", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned this way, you can activate 1 of these effects: \u{25cf} Increase the Level of this card by the Level of the Beast-Type monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
