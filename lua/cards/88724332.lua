-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88724332, "Night Dragolich", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Change all non-Wyrm-Type Attack Position monsters that were Special Summoned from the Main or Extra Deck to Defense Position. All non-Wyrm-Type monsters that were Special Summoned from the Main or Extra Deck lose DEF equal to their original DEF.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = { "extra", "deck" }, filter = { race = "Wyrm", kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
