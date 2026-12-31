-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25171661, "Infernity Dwarf", function(c)
  c:ignition{
    range = { "hand" },
    description = "While you have no cards in your hand, if a monster you control attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    condition = function(g) return #g:hand(g.player) == 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
