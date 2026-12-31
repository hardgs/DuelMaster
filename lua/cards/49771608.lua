-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49771608, "Absorbing Kid from the Sky", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card destroys a monster and sends it to the Graveyard as a result of battle, increase your Life Points by the Level of the destroyed monster x 300 points.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "level", mult = 300 })
    end,
  }
end)
