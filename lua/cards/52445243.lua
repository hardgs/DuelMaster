-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52445243, "Tri-Edge Master", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can apply the appropriate effect, based on the Levels used for its Synchro Summon, or if you used 3 or more monsters as materials, apply all these effects, in sequence.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1 & 5: Destroy 1 other card on the field.", "2 & 4: Draw 1 card.", "3 & 3: Treat this card as a Tuner." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
