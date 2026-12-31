-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63261835, "Cyber Slash Harpie Lady", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Spell/Trap Card or effect is activated (except during the Damage Step) (Quick Effect): You can target 1 monster your opponent controls or 1 \"Harpie\" monster you control; return it to the hand.",
    condition = function(g) return (g.chainLink ~= nil) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "harpie" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
