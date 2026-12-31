-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81344637, "Basilius, Familiar of the Evil Eye", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control an \"Evil Eye\" monster, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can send 1 \"Evil Eye\" Spell/Trap from your Deck to the GY.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "evil eye" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
