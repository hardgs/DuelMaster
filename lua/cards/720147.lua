-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(720147, "Generaider Boss Bite", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute any number of \"Generaider\" monsters, then target 1 face-up Xyz Monster you control; attach exactly that many \"Generaider\" monsters from your hand, field, and/or GY to it, except the monsters Tributed to activate this effect.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "generaider" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
