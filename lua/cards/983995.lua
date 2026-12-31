-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(983995, "Rebound", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a Spell Card, Trap Card, or monster effect that returns a card(s) from the field to the hand: Negate that effect, and if you do, send 1 card from your opponent's hand (at random) or from their side of the field to the Graveyard.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isSpell() end,
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When this Set card is destroyed by your opponent's card effect and sent to the Graveyard: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
