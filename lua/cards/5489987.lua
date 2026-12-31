-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5489987, "Flower Cardian Cherry Blossom with Curtain", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can reveal this card in your hand; draw 1 card, and if you do, show it, then Special Summon this card if the drawn card is a \"Flower Cardian\" monster.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "During either player's Damage Step, when your \"Flower Cardian\" monster battles an opponent's monster: You can discard this card; your battling monster gains 1000 ATK until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
