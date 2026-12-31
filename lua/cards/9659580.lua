-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9659580, "Cubic Karma", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is activated: You can target 1 \"Cubic\" monster you control, except \"Vijam the Cubic Seed\"; send any number of \"Vijam the Cubic Seed\" from your hand and/or Deck to the Graveyard, then that monster gains 800 ATK for each (even if this card leaves the field). During your opponent's turn,",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "cubic", "vijam the cubic seed" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { names = { "vijam the cubic seed" } }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can banish this card from your Graveyard; add 1 \"Cubic\" monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "cubic" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
