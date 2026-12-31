-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52687916, "Trishula, Dragon of the Ice Barrier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned: You can banish up to 1 card each from your opponent's hand, field, and GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
