-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13510157, "Hound of the Tistina", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand or GY and you control a LIGHT \"Tistina\" monster: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "\"Tistina\" monsters you control can attack directly while your opponent controls a face-down Defense Position monster.",
    props = { "direct_attack" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
