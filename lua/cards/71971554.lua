-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71971554, "Road Synchron", function(c)
  c:ignition{
    range = { "monster" },
    description = "When using this card as Synchro Material for the Synchro Summon of a monster other than \"Road Warrior\", reduce this card's Level by 2.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = -2, dur = "end_turn" })
    end,
  }
end)
