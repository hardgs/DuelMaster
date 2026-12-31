-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99199231, "S-Force Origin", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"S-Force\" monster from your hand, GY, or banishment, but banish it when it leaves the field. If another card is banished, while this card is in your GY (except during the Damage Step): You can banish this card; take 2 \"S-Force\" cards from your Deck, except \"S-Force Origin\", banish 1",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
