-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81613061, "War Rock Medium", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While your opponent controls a Special Summoned monster and you control a Level 7 or higher \"War Rock\" monster, during Main Phase 1, neither player can activate the effects of monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Set 1 \"War Rock\" Spell/Trap directly from your Deck, except \"War Rock Medium\", also you cannot Special Summon monsters for the rest of this turn, except Warrior monsters.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "war rock" }, race = "Rock", kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
