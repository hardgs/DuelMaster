-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81231742, "Sorcerous Spell Wall", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Sorcerous Spell Wall",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All monsters you control gain 300 ATK during your turn only. All monsters you control gain 300 DEF during your opponent's turn only.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
