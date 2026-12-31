-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93369354, "Fishborg Blaster", function(c)
  c:ignition{
    range = { "grave" },
    description = "If you control a face-up Level 3 or lower WATER monster: You can discard 1 card; Special Summon this card from your Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
