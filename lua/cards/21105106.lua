-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21105106, "Nekroz of Sophia", function(c)
  c:ignition{
    range = { "hand" },
    description = "During either player's Main Phase 1: You can discard this card and 1 \"Nekroz\" Spell Card; your opponent cannot Special Summon monsters from the Extra Deck during this phase.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "summon" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    description = "When this card is Ritual Summoned: You can banish all other cards on the field and in the Graveyards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "grave", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
