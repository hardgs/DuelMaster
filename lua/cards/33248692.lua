-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33248692, "Option Hunter", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a monster you control is destroyed by battle and sent to the Graveyard. Gain Life Points equal to the original ATK of the destroyed monster.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
