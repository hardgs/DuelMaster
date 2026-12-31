-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37168514, "Gorgonic Cerberus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can make all Rock-Type monsters you control become Level 3.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
