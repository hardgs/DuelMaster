-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40204620, "Megalith Promotion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Level 4 or lower monster you control; its Level becomes double its original Level until the end of this turn (even if this card leaves the field).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
