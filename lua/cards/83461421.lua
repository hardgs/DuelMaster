-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83461421, "Pendulum Storm", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy as many cards in the Pendulum Zones as possible, then you can destroy 1 Spell/Trap your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
