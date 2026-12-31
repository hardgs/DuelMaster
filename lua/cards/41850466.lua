-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41850466, "Numeron Chaos Ritual", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If a face-up \"Number C1: Numeron Chaos Gate Sunya\" you control was destroyed by a monster effect this turn: You can target 1 of your \"Numeron Network\", and 4 of your \"Number\" Xyz Monsters, that are banished or in your GY; Special Summon 1 \"Number C1000: Numerounius\" from the Extra Deck that becomes ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "numeron network", "number" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "number c1000: numerounius" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
