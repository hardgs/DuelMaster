-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32762201, "Ancient Gear Statue", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls more monsters than you do, you can Special Summon this card (from your hand).",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card; Special Summon from your hand or Deck, 1 \"Ancient Gear Golem\" or 1 monster that mentions it, except \"Ancient Gear Statue\", ignoring its Summoning conditions.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
