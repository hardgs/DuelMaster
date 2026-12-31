-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54591086, "Virus Cannon", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute any number of monsters, except Tokens; your opponent sends an equal number of Spells from their Deck to the GY (or all their Spells, if lower than the number of Tributes).",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
