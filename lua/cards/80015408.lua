-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80015408, "Enneacraft Reverth", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Shuffle any number of \"Enneacraft\" Monster Cards from your hand and/or face-up field into the Deck/Extra Deck, then draw cards equal to the number shuffled. If your opponent Normal or Special Summons a monster(s), while this card is in your GY (except during the Damage Step): You can banish this car",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "enneacraft" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
