-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6783559, "Self-Destruct Ant", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "FLIP: Each player takes 1000 damage.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      g:damage(g.player, 1000)
      g:damage(g.opponent, 1000)
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle or card effect and sent to the GY: Inflict 1000 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
