-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42493140, "Centur-Ion Trudea", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can place this card you control and 1 \"Centur-Ion\" monster from your hand or Deck, except \"Centur-Ion Trudea\", in your Spell & Trap Zones as face-up Continuous Traps, also you cannot Special Summon \"Centur-Ion Trudea\" for the rest of this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if this card is a Continuous Trap: You can Special Summon this card, then you can increase its Level by 4.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "level", sel = { t = "event", n = { min = 1, max = 99, all = true } }, delta = 4, dur = "end_turn" })
    end,
  }
end)
