-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50866755, "Fenghuang", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned or flipped face-up: Destroy all Set Spell/Trap Cards your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
