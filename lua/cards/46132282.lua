-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46132282, "Powered Inzektron", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    mandatory = true,
    description = "When this card is Synchro Summoned: This turn, this card cannot be destroyed by battle or by card effects, also you take no damage.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
