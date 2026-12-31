-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19619755, "Performapal Five-Rainbow Magician", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "Each player applies 1 of these effects based on the number of Set cards in their Spell & Trap Zones.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
