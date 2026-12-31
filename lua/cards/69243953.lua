-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69243953, "Butterfly Dagger - Elma", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "When this card is destroyed and sent to the Graveyard while equipped: You can return this card to the hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
