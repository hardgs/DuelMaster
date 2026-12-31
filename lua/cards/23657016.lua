-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23657016, "Tenpai Dragon Genroku", function(c)
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "added_to_hand",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is added to your hand, except by drawing it: You can Special Summon this card as a Tuner, then you can increase its Level by 1.",
    condition = function(g) return kit.self_ok(g, "card") and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "level", sel = { t = "event", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card; Special Summon 1 \"Tenpai Dragon\" monster from your Deck, except \"Tenpai Dragon Genroku\", also you cannot Special Summon for the rest of this turn, except Dragon monsters.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "tenpai dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
