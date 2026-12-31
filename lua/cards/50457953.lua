-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50457953, "Mythic Tree Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 WATER Dragon-Type monster you control; this card's Level becomes the current Level of that monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Dragon", attribute = "WATER", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
