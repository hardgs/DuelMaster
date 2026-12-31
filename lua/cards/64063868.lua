-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64063868, "Kozmo Dark Eclipser", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be targeted by an opponent's card effects.",
    props = { "cannot_be_targeted" },
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "when a Trap Card is activated: You can banish 1 \"Kozmo\" monster from your Graveyard; negate the activation, and if you do, destroy that card.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "kozmo" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle or card effect and sent to the Graveyard: You can banish this card from your Graveyard; add 1 Level 8 or lower \"Kozmo\" monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "kozmo" }, kind = "monster", levelMax = 8 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
