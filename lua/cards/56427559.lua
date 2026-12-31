-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56427559, "Gimmick Puppet Gear Changer", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 \"Gimmick Puppet\" monster you control, except this card; this card's Level becomes the Level of that monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "gimmick puppet" }, kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
