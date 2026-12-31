-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65785782, "Call of Atlantis", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 monster that mentions \"Atlantis, City of the Sea Dragon\" from your Deck to your hand, then if you control \"Atlantis, City of the Sea Dragon\", you can negate the effects of 1 Effect Monster your opponent controls, until the end of this turn. If you control \"Umi\": You can banish this card from y",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
