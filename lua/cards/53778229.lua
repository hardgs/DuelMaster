-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53778229, "Silent Graveyard", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Discard 1 card; effects that activate in the GY this turn are negated.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
