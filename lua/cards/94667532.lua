-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94667532, "Mecha-Dog Marron", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle and sent to the Graveyard, inflict 1000 damage to both players.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      g:damage(g.player, 1000)
      g:damage(g.opponent, 1000)
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card on the field is destroyed and sent to the Graveyard except by battle, inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
