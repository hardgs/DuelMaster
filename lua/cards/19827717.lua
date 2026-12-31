-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19827717, "Return of the Doomed", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 Monster Card from your hand to the Graveyard. Return 1 of your monsters destroyed and sent to your Graveyard as a result of battle during this turn to your hand at the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { kind = "monster" } })
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
