-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15605085, "Genex Solar", function(c)
  c:ignition{
    range = { "monster" },
    description = "Inflict 500 damage to your opponent each time a face-up \"Genex\" monster you control is sent to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
