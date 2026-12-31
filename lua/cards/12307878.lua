-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12307878, "Invoked Purgatrio", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each card your opponent controls.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "opponent", where = "field", filter = {} }, g) end },
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
end)
