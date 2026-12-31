-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20457551, "Iron Core Armor", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a \"Koa'ki Meiru\" monster. During damage calculation only, monsters that battle with the equipped monster lose ATK equal to the equipped monster's Level x 100.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "koa'ki meiru" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
