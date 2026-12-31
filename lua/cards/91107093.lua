-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91107093, "Electromagnetic Shield", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Electromagnetic Shield",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Level 3 or lower Defense Position Thunder-Type monsters you control cannot be destroyed by battle. Destroy this card if you control a face-up Attack Position monster.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Thunder", kind = "monster", levelMax = 3 }, t, g) end,
  }
end)
