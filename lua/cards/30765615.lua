-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30765615, "Ringowurm, the Dragon Guarding the Hundred Apples", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up non-Effect Monster is on the field: You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if you Synchro Summoned this turn: You can banish this card from your GY; Special Summon 1 \"Hundred Apples Token\" (Wyrm/LIGHT/Level 2/ATK 100/DEF 100).",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Hundred Apples", atk = 0, def = 0, level = 2, attribute = "LIGHT" })
    end,
  }
end)
