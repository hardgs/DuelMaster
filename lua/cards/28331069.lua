-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28331069, "Neo Galaxy-Eyes Photon Dragon - Photon Howling", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Xyz Summoned: You can take 1 \"Photon\" monster from your Deck, and either Special Summon it in Defense Position or attach it to this card as material.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can detach 3 materials from this card; Tribute 1 other Xyz Monster, and if you do, negate the effects of all other face-up cards currently on the field until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 3 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isXyz = true, excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true, excludeSelf = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
