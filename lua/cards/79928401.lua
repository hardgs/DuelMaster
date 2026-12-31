-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79928401, "Victorica, Angel of Bravery", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can Special Summon 1 Level 5 or higher LIGHT monster from your hand, but you lose LP equal to its original ATK, also its ATK becomes doubled until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { attribute = "LIGHT", kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "scaleStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in the Monster Zone is destroyed: You can banish 1 other Fairy monster from your GY; add 1 Fairy monster with the same Level as that monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Fairy", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fairy", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
