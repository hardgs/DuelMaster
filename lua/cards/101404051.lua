-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(101404051, "Dimensional Ascension", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 monster that mentions \"Endless Darkness\" from your GY or banishment, or if you activated this card the turn your opponent activated a card or effect, you can Special Summon from your Deck instead. At the start of the Battle Phase: You can banish this card from your GY; Special Summo",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { names = { "blue-eyes white dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
