-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34251483, "Goblin Marauding Squad", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack, your opponent cannot activate cards or effects.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
end)
