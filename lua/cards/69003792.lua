-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69003792, "Megalith Unformed", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Megalith Unformed",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Activate 1 of these effects; \u{25cf} All monsters your opponent controls lose 500 ATK for each Ritual Monster on the field, until the end of this turn.",
    stat = { atk = -500 },
    appliesTo = function(g, t) return t.controller == g.opponent and t:isMonster() end,
  }
end)
