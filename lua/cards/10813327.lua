-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10813327, "Waking the Dragon", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this Set card in its owner's control has left the field because of an opponent's effect, and is now in the GY or banished: You can Special Summon 1 monster from your Deck or Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
