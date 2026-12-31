-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60517697, "Poseidra Abyss, the Atlantean Dragon Lord", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Xyz Summoned card is sent to the GY: You can discard 1 card to the GY; Special Summon 3 Level 3 or lower Fish, Sea Serpent, and/or Aqua monsters from your hand and/or GY.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Sea Serpent", kind = "monster", levelMax = 3 }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
