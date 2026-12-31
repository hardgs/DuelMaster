-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56240989, "Evoltile Casinerio", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase, if this card destroyed an opponent's monster by battle: You can Tribute this card; Special Summon 2 Level 6 or lower FIRE Dinosaur-Type monsters with the same name from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dinosaur", attribute = "FIRE", kind = "monster", levelMax = 6 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
