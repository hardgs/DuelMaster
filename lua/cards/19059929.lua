-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19059929, "Fire Formation - Gyokkou", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Fire Formation - Gyokkou",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "While this card is face-up on the field, that Set card cannot be activated. All Beast-Warrior-Type monsters you control gain 100 ATK.",
    stat = { atk = 100 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Beast-Warrior", kind = "monster", faceUp = false }, t, g) end,
  }
end)
