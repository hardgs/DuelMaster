-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66947913, "Rising Fire", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "(This card is always treated as a \"Salamangreat\" card.)\nIf you control no monsters: Activate this card by targeting 1 FIRE monster in your GY; Special Summon it and equip it with this card. The equipped monster gains 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 1,
    event = "left_field",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card leaves the field, destroy that monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in your possession is destroyed by an opponent's card effect: You can banish 1 monster on the field.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
