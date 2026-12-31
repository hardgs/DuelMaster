-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83319154, "Annihilate Retroglight", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a monster effect on the field, except monsters that were Summoned this turn: Negate that activation, then you can banish (face-down) all face-up monsters your opponent controls, except monsters Summoned this turn.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = false }, n = { min = 1, max = 99, all = true } }, faceDown = true })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 3,
    description = "If this Set card in its owner's control is destroyed by an opponent's card effect: You can Set 1 Trap from your Deck.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
