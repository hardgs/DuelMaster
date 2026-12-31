-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2671330, "Hyper Hammerhead", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "At the end of the Damage Step, if an opponent's monster that battled this card is not destroyed: Return that opponent's monster to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
