-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14761450, "Penguin Squire", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster is Set on your field (except during the Damage Step): You can Special Summon this card from your hand, then you can reduce its Level by 1 or 2.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 face-down Defense Position monster you control; change it to face-up Defense Position, and if you do, its effects are negated unless it is a \"Penguin\" monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = false } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
