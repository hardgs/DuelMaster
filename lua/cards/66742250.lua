-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66742250, "Curse of Anubis", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Change all Effect Monsters on the field to Defense Position. Until the end of this turn, the original DEF of those monsters becomes 0, also their battle positions cannot be changed.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
