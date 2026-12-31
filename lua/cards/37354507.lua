-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37354507, "Ninja Grandmaster Saizo", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Set 1 \"Ninjitsu Art\" Spell/Trap directly from your Deck.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ninjitsu art" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card points to a monster(s), this card cannot be targeted for an attack, also your opponent cannot target it with card effects.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "cannot_be_targeted", dur = "end_turn" })
    end,
  }
end)
