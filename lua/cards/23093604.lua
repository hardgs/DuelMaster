-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23093604, "X-Saber Pashuul", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your opponent's Standby Phases: You take 1000 damage.",
    condition = function(g) return g.phase == "standby" and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "me" })
    end,
  }
end)
