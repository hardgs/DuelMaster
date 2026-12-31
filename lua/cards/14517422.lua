-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14517422, "Darklord Contact", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Darklord\" monster from your GY in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "darklord" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
