-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93854893, "Dingirsu, the Orcust of the Evening Star", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can activate 1 of these effects; \u{25cf} Send 1 card your opponent controls to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
