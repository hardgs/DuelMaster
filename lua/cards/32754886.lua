-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32754886, "Black Illusion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Black Illusion",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Until the end of this turn, all DARK Spellcaster-Type monsters with 2000 or more ATK you currently control cannot be destroyed by battle, their effects are negated, also they are unaffected by your opponent's card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ race = "Spellcaster", attribute = "DARK", kind = "monster", atkMin = 2000 }, t, g) end,
  }
end)
