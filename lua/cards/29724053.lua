-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29724053, "Summon Gate", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each player can Special Summon a maximum of 3 monsters from the Extra Deck each turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
