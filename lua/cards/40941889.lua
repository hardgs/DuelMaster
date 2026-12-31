-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40941889, "ZW - Asura Strike", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Utopia\" monster you control; equip this monster from your hand or your side of the field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "utopia" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "It gains 1000 ATK.",
    stat = { atk = 1000 },
  }
end)
