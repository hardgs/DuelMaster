-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30707994, "Maximum Six", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    mandatory = true,
    description = "When this card is Tribute Summoned: Roll a six-sided die, and this card gains ATK equal to the result x 200.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
