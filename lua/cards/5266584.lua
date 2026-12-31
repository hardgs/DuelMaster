-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5266584, "Salamangreat Bastella", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters, or all monsters you control are \"Salamangreat\" monsters: You can Special Summon this card from your hand, then you can increase or decrease the Level of 1 monster on the field by 1.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you Link Summon a Link-3 or higher FIRE Link Monster while this card is in your GY: You can banish this card; Set 1 \"Salamangreat\" Trap from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "salamangreat" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
