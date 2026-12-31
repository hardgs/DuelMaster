-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96700602, "Barrier Wave", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate by Tributing 1 Synchro Monster when an opponent's monster declares an attack. Change all Attack Position monsters your opponent controls to Defense Position. Then, inflict damage to your opponent equal to the attacking monster's DEF.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "def", mult = 1 })
    end,
  }
end)
