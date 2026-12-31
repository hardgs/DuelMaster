-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6494106, "Evil Eye Defeat", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control an \"Evil Eye\" monster: Target 1 monster on the field, or up to 2 instead if \"Evil Eye of Selene\" is in your Spell & Trap Zone; return them to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "spelltrap", who = "both", filter = { names = { "evil eye of selene" }, kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
