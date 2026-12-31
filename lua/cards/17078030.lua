-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17078030, "Wall of Revealing Light", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Wall of Revealing Light",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Activate by paying any multiple of 1000 Life Points. Monsters your opponent controls cannot attack if their ATK is less than or equal to the amount you paid.",
    props = { "cannot_attack" },
    appliesTo = function(g, t) return t.controller == g.opponent and t:isMonster() end,
  }
end)
