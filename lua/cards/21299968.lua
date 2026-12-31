-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21299968, "Ashtrama Yoami", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned, or sent from the field to the GY: You can add to your hand, or Set, 1 \"Ashtra\" Trap from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have a Trap in your GY: You can return as many face-down cards on the field as possible to the hand, then if you have 5 or more Traps in your GY, you can return all cards your opponent controls to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = false }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
