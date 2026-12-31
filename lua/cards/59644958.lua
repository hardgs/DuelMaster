-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59644958, "Overlay Owl", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can pay 600 Life Points; detach 1 Xyz Material from a monster on the field.",
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 600 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
