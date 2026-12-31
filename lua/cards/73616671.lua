-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73616671, "Illusion Magic", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 Spellcaster monster; add up to 2 copies of \"Dark Magician\" from your Deck and/or GY to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Spellcaster", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
