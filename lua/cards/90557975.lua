-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90557975, "Updraft", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Remove all Fog Counters from the field. Inflict 300 damage to your opponent for each Fog Counter you removed.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
