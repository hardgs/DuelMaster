-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76840111, "Soul of the Supreme Celestial King", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 Spellcaster Pendulum Monster with 2500 original ATK; Fusion Summon 1 \"Supreme King Z-ARC\" from your Extra Deck by banishing Fusion Materials mentioned on it from your hand, Deck, Extra Deck, field, and/or GY, but negate its effects unless at least 1 each of your \"Pendulum Dragon\", \"Xyz Dra",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Spellcaster", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
