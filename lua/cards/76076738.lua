-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76076738, "Dragon Nails", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a DARK monster. It gains 600 ATK, also it cannot be destroyed by your opponent's card effects.",
    stat = { atk = 600 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY because the equipped monster was destroyed by battle and sent to the GY: You can Special Summon that monster, and if you do, equip this card to it, but banish this card when it leaves the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
