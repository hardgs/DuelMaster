-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37457534, "Ancient Gear Tank", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to an \"Ancient Gear\" monster. It gains 600 ATK.",
    stat = { atk = 600 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed and sent to the Graveyard: Inflict 600 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 600, who = "opponent" })
    end,
  }
end)
