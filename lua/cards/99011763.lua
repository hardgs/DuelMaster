-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99011763, "Beat Cop from the Underworld", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned using 2 DARK monsters with different names as material, it gains this effect.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "You can Tribute 1 monster, then target 1 face-up card on the field; place 1 Patr" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "counter", mode = "add", kind = "Patrol", n = 1, sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
