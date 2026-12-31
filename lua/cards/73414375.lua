-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73414375, "Dimension Jar", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Both players can remove from play up to 3 monsters from their opponent's Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
