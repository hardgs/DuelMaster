-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100465010, "Void Ogre Dragon Zero", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by card effects while you have a DARK monster with 0 ATK or DEF in your GY.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "If this card is Synchro Summoned: You can send 1 \"Infernity\" monster from your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "infernity" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a card or effect and you have no cards in your hand (Quick Effect): You can negate the activation, and if you do, destroy that card, and if you do that, this card gains 500 ATK.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
