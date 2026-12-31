-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1006081, "Junk Changer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned: You can target 1 \"Junk\" monster on the field, then activate 1 of these effects; \u{25cf} Increase its Level by 1.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "junk" }, kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Reduce its Level by 1." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
      end
    end,
  }
end)
