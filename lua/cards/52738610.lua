-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52738610, "Dance Princess of the Nekroz", function(c)
  c:continuous{
    range = { "monster" },
    description = "\"Nekroz\" Ritual Monsters you control cannot be targeted by an opponent's card effects.",
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", isRitual = true }, t, g) end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tributed by a card effect: You can target 1 of your banished \"Necroz\" monsters, except \"Dance Princess of the Nekroz\"; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.reason == "tribute" end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { names = { "necroz", "dance princess of the nekroz" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
