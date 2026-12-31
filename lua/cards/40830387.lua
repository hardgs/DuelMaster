-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40830387, "Ancient Gear Fist", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to an \"Ancient Gear\" monster. At the end of the Damage Step, if the equipped monster battled a monster and is still on the field: Destroy the monster it battled.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "ancient gear" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
