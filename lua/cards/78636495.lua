-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78636495, "Slate Warrior", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: This card gains 500 ATK and DEF.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle: The monster that destroyed it loses 500 ATK and DEF.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
    end,
  }
end)
