-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95561280, "Poisonous Winds", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Poisonous Winds",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "WIND monsters cannot be Special Summoned. All face-up WIND monsters on the field lose 500 ATK.",
    stat = { atk = -500 },
    appliesTo = function(g, t) return kit.matches({ attribute = "WIND", kind = "monster", faceUp = true }, t, g) end,
  }
end)
