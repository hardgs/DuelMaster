-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54120521, "The Legend of Tickets", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 card in your GY; place it on top of the Deck during the End Phase of this turn, also draw 2 cards instead of 1 for your normal draw during your next Draw Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
