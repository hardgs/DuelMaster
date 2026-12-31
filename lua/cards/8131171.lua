-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8131171, "Sinister Serpent", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Standby Phase, if this card is in your GY: You can add it to your hand, also banish 1 \"Sinister Serpent\" from your GY during your opponent's next End Phase.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { names = { "sinister serpent" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
