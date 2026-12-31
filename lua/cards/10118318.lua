-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10118318, "Reinforce Truth", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Special Summon 1 Level 2 or lower Warrior-Type monster from your Deck. You cannot conduct your Battle Phase the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Warrior", kind = "monster", levelMax = 2 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
