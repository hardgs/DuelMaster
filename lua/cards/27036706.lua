-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27036706, "Starry Knight Ciel", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand: You can return 1 \"Starry Knight\" monster or 1 Level 7 LIGHT Dragon monster you control to the hand, except \"Starry Knight Ciel\"; Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters: You can banish this card from your GY; Special Summon 1 Level 7 LIGHT Dragon monster from your hand.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dragon", attribute = "LIGHT", kind = "monster", level = 7 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
