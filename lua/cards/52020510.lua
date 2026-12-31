-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52020510, "Dinomorphia Alert", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Pay half your LP; Special Summon up to 2 \"Dinomorphia\" monsters from your GY whose total Levels equal 8 or less, but you cannot declare an attack with them this turn, also you cannot Special Summon for the rest of this turn, except \"Dinomorphia\" monsters. When your opponent activates a card or effec",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "dinomorphia" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
