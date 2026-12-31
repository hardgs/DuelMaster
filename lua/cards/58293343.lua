-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58293343, "Tyrant Burst Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can target 1 face-up monster you control; equip this monster to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "It gains 400 ATK/DEF, also it can make 3 attacks during each Battle Phase.",
    stat = { atk = 400, def = 400 },
  }
end)
