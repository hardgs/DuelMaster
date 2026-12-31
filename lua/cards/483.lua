-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(483, "Parallel Teleport", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 Psychic monster with a Level; Special Summon 1 Level 7 or lower Psychic monster from your Deck or Extra Deck, then if the original Level of the Tributed monster is different from that of the Special Summoned monster on the field, you lose LP equal to the difference x 1000. You cannot Speci",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Psychic", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { race = "Psychic", kind = "monster", levelMax = 7 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
