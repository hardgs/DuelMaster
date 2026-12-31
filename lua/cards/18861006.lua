-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18861006, "Crimson Firewing Pegasus", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls more monsters than you do, you can Special Summon this card (from your hand), and if you do, it can attack directly this turn.",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a monster effect on the field (Quick Effect): You can inflict damage to your opponent equal to the Chain Link number of this effect x 300, also this card cannot be destroyed by effects activated before this one in this Chain.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 300 })
    end,
  }
end)
