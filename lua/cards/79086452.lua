-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79086452, "Gimmick Puppet Bisque Doll", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Special Summon this card (from your hand) by discarding 1 \"Gimmick Puppet\" monster.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your GY; your opponent cannot target \"Gimmick Puppet\" monsters you control with card effects this turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
