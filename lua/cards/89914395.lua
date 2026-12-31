-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89914395, "Divine Relic Mjollnir", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Aesir\" monster you control; it can make a second attack during each Battle Phase this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "aesir" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
