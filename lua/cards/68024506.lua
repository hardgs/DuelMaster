-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68024506, "Magical Musketeer Calamity", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a Spell/Trap Card is activated in this card's column: You can target 1 \"Magical Musket\" monster in your GY; Special Summon it in Defense Position.",
    condition = function(g) return (g.chainLink ~= nil) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "magical musket" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
