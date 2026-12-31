-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(403847, "The A. Forces", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The A. Forces",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All Warrior-Type monsters you control gain 200 ATK for each Warrior or Spellcaster-Type monster you control.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Spellcaster", kind = "monster" }, t, g) end,
  }
end)
