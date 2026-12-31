-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48800175, "The Melody of Awakening Dragon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 card; add up to 2 Dragon monsters with 3000 or more ATK and 2500 or less DEF from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", kind = "monster", atkMin = 3000, defMax = 2500 }, n = { min = 1, max = 2 } }, reveal = true })
    end,
  }
end)
