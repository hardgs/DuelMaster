-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96704018, "Heraldic Beast Berners Falcon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Summoned: You can make all face-up Level 5 or higher monsters you currently control become Level 4.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
