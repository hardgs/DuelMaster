-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41128647, "Dinomic Powerload", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Dinomic Powerload",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Dinomist\" monsters on the field gain 300 ATK and DEF. If a \"Dinomist\" monster you control battles, your opponent cannot activate cards or effects until the end of the Damage Step.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ names = { "dinomist" }, kind = "monster" }, t, g) end,
  }
end)
