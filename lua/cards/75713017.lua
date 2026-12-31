-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75713017, "Prometeor, the Burning Star", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this attacking card destroys a monster in your opponent's Main Monster Zone: You can discard 1 card; this card can attack again in a row, also the zone that monster was in cannot be used until the end of the next turn.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
