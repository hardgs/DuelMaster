-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96156729, "Windwitch Chimes", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Windwitch\" monster you control; Special Summon 1 \"Windwitch\" monster with a different name from your Deck in Defense Position. You cannot Special Summon monsters the turn you activate this card, except WIND monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "windwitch" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "windwitch" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
