-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26704411, "The Fabled Kokkator", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the GY: You can discard 1 \"Fabled\" monster; draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "fabled" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
