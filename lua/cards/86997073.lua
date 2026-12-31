-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86997073, "Fortissimo the Mobile Fortress", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Special Summon 1 \"Meklord Army\" monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "meklord army" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
