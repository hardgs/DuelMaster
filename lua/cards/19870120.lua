-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19870120, "March of the Monarchs", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "March of the Monarchs",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Tribute Summoned monsters you control cannot be targeted by, or destroyed by, card effects. You cannot Special Summon monsters from the Extra Deck.",
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
