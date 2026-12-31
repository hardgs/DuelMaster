-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89907227, "White Aura Bihamut", function(c)
  c:ignition{
    range = { "monster" },
    description = "During your turn, when this card is Synchro Summoned: You can Special Summon 1 \"Divine Dragon Token\" (Fish/WATER/Level 10/ATK 3300/DEF 3000) in Defense Position.",
    condition = function(g) return g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Divine Dragon", atk = 0, def = 0, level = 10, attribute = "WATER", pos = "defense" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per opponent's turn, while you control no Tokens (Quick Effect): You can Special Summon 1 \"Divine Dragon Token\".",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Divine Dragon", atk = 0, def = 0, level = 1 })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card you control is destroyed by an opponent's card effect and sent to your GY, while you control a \"Divine Dragon Token\": You can Special Summon this card in Defense position.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
end)
