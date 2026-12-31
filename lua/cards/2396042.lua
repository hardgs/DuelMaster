-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2396042, "Steel Cavalry of Dinon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "At the start of the Damage Step, if this card battles a Pendulum Monster: This card's ATK and DEF become half its current ATK and DEF until the end of the Damage Step.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "def", factor = 2, dur = "permanent" })
    end,
  }
end)
