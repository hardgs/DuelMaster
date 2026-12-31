-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87557188, "The Stern Mystic", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Reveal all face-down cards on the field (Flip Effects are not activated), then return them to their original positions.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
