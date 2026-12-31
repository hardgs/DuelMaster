-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30382214, "Flower Cardian Cherry Blossom", function(c)
  c:ignition{
    range = { "hand" },
    description = "If you control a Level 2 or lower \"Flower Cardian\" monster: You can Special Summon this card from your hand, also you cannot Normal or Special Summon monsters for the rest of this turn, except \"Flower Cardian\" monsters.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "flower cardian" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 \"Flower Cardian\" monster; draw 1 card, and if you do, show it, then, if it is a \"Flower Cardian\" monster, you can take 1 \"Flower Cardian\" monster from your Deck, except \"Flower Cardian Cherry Blossom\", and either add it to your hand or Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "flower cardian" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
