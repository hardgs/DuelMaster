-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88472456, "Zombyra the Dark", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot attack your opponent directly.",
    props = { "cannot_attack" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card destroys a monster by battle: This card loses 200 ATK.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -200, dur = "end_turn" })
    end,
  }
end)
