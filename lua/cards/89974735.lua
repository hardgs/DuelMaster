-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89974735, "Burgundy the Magic Elf", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a card(s) is discarded from your opponent's hand by card effect (except during the Damage Step): You can inflict 400 damage to your opponent for each card discarded.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is destroyed by battle and sent to the GY: You can discard 1 random card from your opponent's hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
