-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50065971, "Superheavy Samurai Stealth Ninja", function(c)
  c:ignition{
    range = { "grave" },
    description = "If you have no Spell/Trap Cards in your Graveyard: You can halve this card's original DEF until the end of this turn, and if you do, this card can attack your opponent directly this turn.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "def", factor = 0.5, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the next Standby Phase after this card was destroyed by a card effect and sent to the Graveyard: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
