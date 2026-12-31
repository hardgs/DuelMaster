-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84544192, "Ultimate Crystal Rainbow Dragon Overdrive", function(c)
  c:continuous{
    range = { "monster" },
    description = "While 7 or more of your \"Crystal Beast\" monsters with different names are banished, this card gains 7000 ATK.",
    stat = { atk = 7000 },
  }
  c:quick{
    range = { "banished" },
    speed = 2,
    description = "If this card has not battled this turn (Quick Effect): You can Tribute this card; shuffle as many cards on the field as possible into the Deck, and if you do, Special Summon any number of your banished \"Crystal Beast\" monsters.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { names = { "crystal beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
