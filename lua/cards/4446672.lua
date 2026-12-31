-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4446672, "Ancient Gear Explosive", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 \"Ancient Gear\" monster you control; destroy it, and if you do, inflict damage to your opponent equal to half its original ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "ancient gear" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
