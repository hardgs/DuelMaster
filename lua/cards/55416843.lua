-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55416843, "Feast of the Wild LV5", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon up to 2 Level 5 Warrior-Type monsters from your hand and/or Graveyard, but their effects are negated, also, for the rest of this turn, they cannot attack.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Warrior", kind = "monster", level = 5 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
