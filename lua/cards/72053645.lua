-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72053645, "Weather Report", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Destroys all of your opponent's face-up \"Swords of Revealing Light\" on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
