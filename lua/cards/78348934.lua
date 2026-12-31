-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78348934, "Karma of the Destruction Swordsman", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target up to 3 monsters of the same Type in your opponent's Graveyard; banish them, and if you do, 1 \"Buster Blader\" monster or 1 \"Destruction Sword\" monster you control gains 500 ATK and DEF for each of those banished monsters, until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "grave", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "buster blader", "destruction sword" }, kind = "monster" }, n = { min = 1, max = 1 } }, atk = 500, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your Graveyard: You can discard 1 \"Destruction Sword\" card; add this card to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "destruction sword" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
