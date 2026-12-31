-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23558733, "Phoenixian Cluster Amaryllis", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card you control is destroyed and sent to the Graveyard, inflict 800 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your End Phase, you can remove from play 1 Plant-Type monster from your Graveyard to Special Summon this card from your Graveyard in Defense Position.",
    condition = function(g) return g.phase == "end" and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "defense" }) end
    end,
  }
end)
