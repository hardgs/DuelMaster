-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10774240, "Skull Guardian, Protector of the Voiceless Voice", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    description = "If this card is Ritual Summoned: You can add 1 \"Voiceless Voice\" monster, or 1 Ritual Monster (Warrior or Dragon), from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "voiceless voice" }, race = "Dragon", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a card or effect while you control \"Lo, the Prayers of the Voiceless Voice\" (Quick Effect): You can negate the activation, and if you do, destroy that card.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
