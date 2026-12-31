-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78082039, "Closed Forest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Closed Forest",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All Beast-Type monsters you control gain 100 ATK for each monster in your Graveyard. Field Spell Cards cannot be activated. Field Spell Cards cannot be activated during the turn this card is destroyed.",
    stat = { atk = 100 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Beast", kind = "spell", isFieldSpell = true }, t, g) end,
  }
end)
