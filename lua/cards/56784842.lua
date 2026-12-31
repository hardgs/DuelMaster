-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56784842, "Angel O7", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    mandatory = true,
    description = "When this card is Tribute Summoned, it gains the following effect: \u{25cf} The effects of Effect Monsters cannot be activated.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
