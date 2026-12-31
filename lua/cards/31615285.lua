-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31615285, "Cactus Bouncer", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Special Summoned. While another Plant monster is on the field, neither player can Special Summon monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
