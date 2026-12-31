-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54048462, "Fabled Valkyrus", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 Fiend monster; draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { race = "Fiend", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
