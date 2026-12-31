-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17509503, "The Revenge of the Normal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon Level 4 or lower monsters from your hand, up to the number of monsters your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
