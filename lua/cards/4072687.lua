-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4072687, "Unacceptable Result", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control a Spellcaster monster: Special Summon 1 \"Fortune Fairy\" monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "fortune fairy" }, race = "Fairy", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
