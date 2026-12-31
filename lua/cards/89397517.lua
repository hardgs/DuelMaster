-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89397517, "Legend of Heart", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Pay 2000 LP and Tribute 1 Warrior monster; banish up to 3 \"Legendary Dragon\" Spells with different names from your hand and/or GY, and if you do, Special Summon that many \"Legendary Knight\" monsters with different names from your hand, Deck, and/or GY.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Warrior", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "grave", "hand" }, filter = { names = { "legendary dragon" }, race = "Dragon" }, n = { min = 1, max = 3 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "legendary knight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
