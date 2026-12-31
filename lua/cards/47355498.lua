-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47355498, "Necrovalley", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Necrovalley",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All \"Gravekeeper's\" monsters gain 500 ATK and DEF. Cards in the Graveyard cannot be banished. Negate any card effect that would move a card in the Graveyard to a different place. Negate any card effect that changes Types or Attributes in the Graveyard.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return kit.matches({ names = { "gravekeeper's" }, kind = "monster" }, t, g) end,
  }
end)
