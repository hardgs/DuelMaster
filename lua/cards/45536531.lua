-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45536531, "Funny Dark Rabbit", function(c)
  c:ignition{
    range = { "monster" },
    description = "After you Normal or Special Summon this card, you can Normal Summon 1 monster that mentions \"Toon World\" during your Main Phase this turn, in addition to your Normal Summon/Set (you can only gain this effect once per turn).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can take 1 \"Toon\" Field or Continuous Spell from your Deck and either add it to your hand or place it face-up on your field.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
