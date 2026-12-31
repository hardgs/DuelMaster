-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3117804, "Superheavy Samurai Big Benkei", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned: You can change its battle position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
