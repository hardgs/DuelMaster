-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64599569, "Chimeratech Overdragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    mandatory = true,
    description = "If this card is Fusion Summoned: Send all other cards you control to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
