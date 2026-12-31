-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26345570, "Chronomaly Pyramid Eye Tablet", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Chronomaly Pyramid Eye Tablet",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Chronomaly\" monsters you control gain 800 ATK.",
    stat = { atk = 800 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "chronomaly" }, kind = "monster" }, t, g) end,
  }
end)
