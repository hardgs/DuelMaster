-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10307853, "Garden of Talistones", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Standby Phase: You can reveal 5 Continuous Traps from your Deck with different names, your opponent randomly picks 1 for you to Set, and shuffle the rest into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
