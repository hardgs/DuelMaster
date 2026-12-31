-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29216198, "Gravitic Orb", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Change the battle positions of all face-up monsters your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
