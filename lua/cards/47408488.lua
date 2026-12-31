-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47408488, "Crystal Tree", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a \"Crystal Beast\" monster(s) is placed in either player's Spell & Trap Zone, place 1 Crystal Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Crystal", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can send this card to the GY; take a number of \"Crystal Beast\" monsters from your Deck equal to the number of Crystal Counters that were on this card, and place them face-up in your Spell & Trap Zone as Continuous Spells.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
