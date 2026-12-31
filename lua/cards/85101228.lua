-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85101228, "Morphtronic Bind", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Morphtronic Bind",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "While you control a face-up \"Morphtronic\" monster, all Level 4 or higher monsters your opponent controls cannot attack or change their battle positions.",
    props = { "cannot_attack" },
    appliesTo = function(g, t) return t.controller == g.opponent and t:isMonster() end,
  }
end)
