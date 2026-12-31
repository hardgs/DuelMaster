-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2377034, "Neo Flamvell Hedgehog", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card is destroyed by battle, select 1 card in your opponent's Graveyard and remove it from play.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this card on the field is destroyed by a card effect, select 1 FIRE monster with 200 or less DEF in your Graveyard, except \"Neo Flamvell Hedgehog\", and add it to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
