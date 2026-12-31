-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4026187, "Teller of Fairy Tails", function(c)
  c:continuous{
    range = { "monster" },
    description = "\"Fairy Tail\" monsters you control cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Fairy", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    description = "If this card is Fusion Summoned using \"Prince of Fairies\" as material: You can destroy as many cards your opponent controls as possible, and if you do, inflict 500 damage to your opponent for each card destroyed.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
  c:quick{
    range = { "monster", "hand" },
    speed = 3,
    description = "When your opponent activates a card or effect (Quick Effect): You can banish 1 \"Fairy Tail\" card from your hand or GY; negate the activation, and if you do, destroy that card.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
