-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90200789, "Ninjitsu Art of Super-Transformation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by targeting 1 \"Ninja\" monster you control and 1 face-up monster your opponent controls; send them to the GY, then Special Summon 1 Dragon, Dinosaur, or Sea Serpent monster from your Deck whose Level is less than or equal to the combined original Levels of the sent monster(s).",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Sea Serpent", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave", "banished", "hand", "deck", "extra" },
    speed = 2,
    event = "left_field",
    mandatory = true,
    description = "When this card leaves the field, banish that monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
