-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(675319, "Zodiac Sign", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "All \"Zoodiac\" monsters you control gain 300 ATK and DEF. Monsters your opponent controls cannot target face-up Beast-Warrior-Type monsters you control for attacks, except the Beast-Warrior-Type monster you control with the highest ATK (either, if tied).",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "zoodiac" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a \"Zoodiac\" monster(s) you control would be destroyed by card effect, you can destroy 1 monster in your hand or field instead of 1 \"Zoodiac\" monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "zoodiac" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
