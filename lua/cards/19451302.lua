-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19451302, "Serpent Suppression", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Serpent Suppression",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Face-up Attack Position monsters with 0 ATK your opponent controls cannot be destroyed by battle with \"Reptilianne\" monsters.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster", atk = 0, faceUp = true }, t, g) end,
  }
end)
