-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88190790, "Assault Armor", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a Warrior-Type monster that is the only monster you control. It gains 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase 1, you can send this equipped card to the Graveyard to allow the equipped monster to attack twice during each Battle Phase this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
