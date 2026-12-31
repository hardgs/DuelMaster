-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92519087, "Virtual World Kyubi - Shenshen", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, except the turn this card was sent to the GY: You can banish 2 other monsters from your GY with different original Types and Attributes from each other; Special Summon this card from your GY.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
