-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13532663, "Dummy Golem", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Your opponent selects 1 monster they control.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
