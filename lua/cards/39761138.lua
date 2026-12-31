-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39761138, "Neo Flamvell Shaman", function(c)
  c:ignition{
    range = { "monster" },
    description = "If your opponent does not have any Spell Cards in their Graveyard when this effect activates, inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
