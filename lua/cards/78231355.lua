-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78231355, "Dragonmaid Hospitality", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Dragonmaid\" monster from your hand or GY in Defense Position, then, you can send 1 \"Dragonmaid\" monster with the same Attribute, but a different Level, from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "dragonmaid" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
