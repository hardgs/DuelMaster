-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2694423, "Medusa Worm", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flip_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Flip Summoned, destroy 1 monster on your opponent's side of the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
