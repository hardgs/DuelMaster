-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100462001, "Trinitas Magistus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is Special Summoned from the Extra Deck: You can equip 1 \"Magistus\" or Spellcaster monster from your Extra Deck to this card as an Equip Spell.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can discard 1 card; return all Fusion, Synchro, Xyz, and Link Monsters from your opponent's field and GY to the Extra Deck.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your opponent's Main Phase (Quick Effect): You can add 1 \"Magistus\" card from your GY or banishment to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
