-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7200041, "Metal Shooter", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned, place 2 counters on it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 2, sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 800 ATK for each of these counters on it.",
    stat = { atk = function(g, t) return 800 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = {} }, g) end },
  }
  c:continuous{
    range = { "monster" },
    description = "If this card would be destroyed by a card effect, remove 1 of this card's counters instead.",
    props = { "indestructible_effect" },
  }
end)
