-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19932396, "First Step Towards Infestation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Return 1 face-up Tribute Summoned \"Steelswarm\" monster you control to the hand; draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "steelswarm" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
