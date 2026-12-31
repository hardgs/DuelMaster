-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74439492, "Scrap Sheen", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Scrap Sheen",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Select 1 face-up \"Scrap\" monster you control and destroy it. All face-up \"Scrap\" monsters you control gain 1000 ATK until the End Phase.",
    stat = { atk = 1000 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "scrap" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
