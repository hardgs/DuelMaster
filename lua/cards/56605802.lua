-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56605802, "Phantom Cricket", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Return 1 face-down monster from the field to the top of its owner's Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
