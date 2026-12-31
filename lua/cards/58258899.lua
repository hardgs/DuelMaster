-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58258899, "TGX300", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "TGX300",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All face-up monsters you control gain 300 ATK for each \"T.G.\" monster you control.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "t.g." }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
