-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11449436, "Glacier Aqua Madoor", function(c)
  c:ignition{
    range = { "hand" },
    description = "At the start of the Damage Step, if this card battles an opponent's monster: You can reveal 1 Normal Monster in your hand; discard 1 card, and if you do, destroy that opponent's monster.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
