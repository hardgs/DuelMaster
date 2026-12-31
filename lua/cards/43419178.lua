-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43419178, "Ashtraya Mikumari-no-Mikoto", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can send 1 \"Ashtra\" card from your Deck to the GY, and if you do, send 1 card on the field to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "ashtra" } }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent activates a monster effect (except during the Damage Step): You can target 1 \"Ashtra\" Trap in your GY or banishment, or if 3 or more cards are face-down on the field, you can target any 1 Trap in your GY instead; Set it.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "both", filter = { names = { "ashtra" }, kind = "trap", faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
