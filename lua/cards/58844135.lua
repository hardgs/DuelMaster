-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58844135, "Antihuman Intelligence ME-PSY-YA", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; add 1 other Pendulum Monster from your hand, or 1 card from your Pendulum Zone, to its owner's Extra Deck face-up, and if you do, Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
