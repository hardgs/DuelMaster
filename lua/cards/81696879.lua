-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81696879, "Centur-Ion Chimerea", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a monster effect as Chain Link 2 or higher (Quick Effect): You can make the activated effect become \"Your opponent places 1 \"Centur-Ion\" monster from their face-up field or GY in their Spell & Trap Zone as a face-up Continuous Trap\", also you cannot Special Summon \"Centu",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if this card is a Continuous Trap: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
