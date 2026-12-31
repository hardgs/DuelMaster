-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75457624, "Ritual Beast's Bond", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Banish 2 \"Ritual Beast\" monsters you control; Special Summon 1 \"Ritual Beast\" monster from your Extra Deck, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "ritual beast" }, race = "Beast", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
