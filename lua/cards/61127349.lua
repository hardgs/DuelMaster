-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61127349, "Big Bang Shot", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 400 ATK.",
    stat = { atk = 400 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 1,
    event = "left_field",
    mandatory = true,
    description = "When this card leaves the field, banish the equipped monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
