-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35550352, "Vanquish Soul, Start!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Vanquish Soul\" monster you control; add 1 \"Vanquish Soul\" monster with a different Attribute from your Deck to your hand. If a \"Vanquish Soul\" monster(s) you control would be destroyed by battle or card effect, you can reveal 1 \"Vanquish Soul\" monster in your hand instead.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "vanquish soul" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vanquish soul" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your End Phase, if you control 2 or more \"Vanquish Soul\" monsters: You can Set 1 \"Vanquish Soul\" Trap from your Deck.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vanquish soul" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
