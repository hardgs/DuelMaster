-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94749594, "Curse of the Ancient Turtle", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 Zombie monster from your hand or GY; send 1 Zombie monster from your Deck to the GY. When your Zombie monster is destroyed by battle: You can banish this card from your GY; Special Summon 1 Zombie monster with 2000 or less DEF from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Zombie", kind = "monster", defMax = 2000 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
