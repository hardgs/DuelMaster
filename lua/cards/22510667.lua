-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22510667, "Gouki The Solid Ogre", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or card effects while it points to a \"Gouki\" monster.",
    props = { "indestructible_battle" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can target 1 \"Gouki\" monster in your Main Monster Zone, except \"Gouki The Solid Ogre\"; move that monster you control to your Main Monster Zone this card points to.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "gouki", "gouki the solid ogre" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
