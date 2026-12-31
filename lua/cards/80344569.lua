-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80344569, "Neo-Spacian Grand Mole", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "At the start of the Damage Step, if this card battles an opponent's monster: You can return both the opponent's monster and this card to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
