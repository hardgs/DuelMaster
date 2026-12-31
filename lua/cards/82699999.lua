-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82699999, "Live\u{2606}Twin Lil-la Sweet", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect in response to your \"Live\u{2606}Twin\" card or effect activation (Quick Effect): You can discard this card; negate that opponent's effect.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Ki-sikil\" monster and this card is in your GY: You can Special Summon this card, but while it is face-up in the Monster Zone, you cannot Special Summon from the Extra Deck, except Fiend monsters.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
