-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10712320, "Vylon Stigma", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 face-up \"Vylon\" Equip Card you control and 1 appropriate face-up monster; equip the first target to the second target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "vylon" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
