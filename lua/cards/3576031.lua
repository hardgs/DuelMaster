-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3576031, "Crystolic Potential", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Crystolic Potential",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Crystron\" monsters you control gain 300 ATK and DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "crystron" }, kind = "monster" }, t, g) end,
  }
end)
