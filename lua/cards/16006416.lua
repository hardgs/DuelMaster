-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16006416, "D/D/D Flame High King Genghis", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If another \"D/D\" monster(s) is Normal or Special Summoned to your field while you control this monster (except during the Damage Step): You can target 1 \"D/D\" monster in your GY; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "d/d" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per your turn, when a Spell/Trap Card, or its effect, is activated (Quick Effect): You can negate the activation.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
