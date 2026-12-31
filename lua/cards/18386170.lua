-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18386170, "Dante, Pilgrim of the Burning Abyss", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be targeted by an opponent's card effects.",
    props = { "cannot_be_targeted" },
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 \"Burning Abyss\" card from your hand to the Graveyard; draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "burning abyss" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle and sent to the Graveyard, or if this card you control is sent to your Graveyard by an opponent's card effect: You can send 1 random card from your opponent's hand to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
