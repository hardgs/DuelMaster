-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31423101, "Divine Sword - Phoenix Blade", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a Warrior monster. It gains 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase, if this card is in your GY: You can banish 2 Warrior monsters from your GY; add this card to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = { race = "Warrior", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
