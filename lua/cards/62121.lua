-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62121, "Castle of Dark Illusions", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: All Zombie-Type monsters gain 200 ATK and DEF.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "These effects last as long as this card is face-up on the field.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
