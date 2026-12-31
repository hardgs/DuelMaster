-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72336818, "Pentestag", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If your linked monster attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
