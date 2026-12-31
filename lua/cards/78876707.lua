-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78876707, "Sacred Noble Knight of King Custennin", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach any number of materials from this card, then target that many cards your opponent controls; return them to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle or card effect and sent to the GY: You can Special Summon 1 \"Noble Knight\" Xyz Monster from your Extra Deck, except \"Sacred Noble Knight of King Custennin\", and if you do, attach this card from the GY to that monster as material.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "noble knight" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
