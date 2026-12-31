-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28741524, "Telekinetic Power Well", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon any number of Level 2 or lower Psychic-Type monsters from your Graveyard. You take damage equal to the total Levels of those monsters x 300.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Psychic", kind = "monster", levelMax = 2 }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
