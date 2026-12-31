-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15939448, "Shield Worm", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "When this card is Summoned, it is changed to Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
