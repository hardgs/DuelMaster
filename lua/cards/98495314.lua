-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98495314, "Sword of Deep-Seated", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster gains 500 ATK/DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card is sent to your GY: Place it on top of your Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
