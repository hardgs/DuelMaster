-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63184227, "Stardust Trail", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster you control is Tributed (except during the Damage Step): You can Special Summon this card from your hand or GY, but banish it when it leaves the field.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Warrior\", \"Synchron\", or \"Stardust\" Synchro Monster is Synchro Summoned using this card as material: You can Special Summon 1 \"Stardust Token\" (Dragon/LIGHT/Level 1/ATK 0/DEF 0).",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Stardust", atk = 0, def = 0, level = 1, attribute = "LIGHT" })
    end,
  }
end)
