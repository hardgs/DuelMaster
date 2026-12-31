-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34611551, "Armed Dragon Flash", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 Level 3 \"Armed Dragon\" monster from your Deck in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "armed dragon" }, race = "Dragon", kind = "monster", level = 3 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
