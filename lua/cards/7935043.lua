-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7935043, "Aegis of the Ocean Dragon Lord", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Aegis of the Ocean Dragon Lord",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Until the End Phase, face-up Level 3 or lower WATER monsters you control cannot be destroyed by battle or by card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ attribute = "WATER", kind = "monster", levelMax = 3, faceUp = true }, t, g) end,
  }
end)
