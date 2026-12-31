-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37803172, "Hazy Flame Peryton", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card with card effects.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 FIRE monster from your hand to the Graveyard and Tribute this card; Special Summon 2 \"Hazy Flame\" monsters from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { attribute = "FIRE", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "hazy flame" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
