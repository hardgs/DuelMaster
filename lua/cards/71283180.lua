-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71283180, "Tornado Bird", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Return 2 Spell or Trap Cards on the field to their owners' hands.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
