-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30845999, "Qlipper Launch", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Qlipper Launch",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Until the end of this turn, all Normal Summoned/Set \"Qli\" monsters currently on the field gain 300 ATK, but are unaffected by other Spell/Trap effects, also their effects are negated.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return kit.matches({ names = { "qli" }, kind = "spelltrap" }, t, g) end,
  }
end)
