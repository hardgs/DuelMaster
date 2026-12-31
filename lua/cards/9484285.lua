-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9484285, "Squeeze, the Full Moon of Raise Moon - JACKPOT!", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Xyz Summoned, or a monster(s) is Special Summoned from the hand (except during the Damage Step): You can detach any number of materials from this card; place that many cards your opponent controls on the bottom of the Deck in any order.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
