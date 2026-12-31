-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49752795, "Dual Avatar Return", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Dual Avatar\" monster in your GY; Special Summon it, then if its original Level is 4 or lower, you can Special Summon 1 \"Dual Avatar Spirit Token\" (Warrior/LIGHT/Level 2/ATK 0/DEF 0).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "dual avatar" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "it, then if its original Level is 4 or lower, you can Special Summon 1 \"Dual Avatar Spirit", atk = 0, def = 0, level = 2, attribute = "LIGHT" })
    end,
  }
end)
