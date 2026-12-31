-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43583400, "Antialian", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this face-up card you control leaves the field because of an opponent's card effect: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
