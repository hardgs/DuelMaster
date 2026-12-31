-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68120130, "Junk Defender", function(c)
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "attack_declared",
    description = "When an opponent's monster declares a direct attack: You can Special Summon this card from your hand.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can have this card gain 300 DEF until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 300 })
    end,
  }
end)
