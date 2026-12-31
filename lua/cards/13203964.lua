-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13203964, "Perfectron Hydradrive Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    mandatory = true,
    description = "If this card is Link Summoned, or at the end of the Damage Step if this card battled: Destroy as many monsters your opponent controls as possible, then inflict 300 damage to your opponent for each Link Monster in your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
