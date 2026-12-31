-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63665606, "Wave-Motion Inferno", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While you have no cards in your hand, face-up \"Infernity\" monsters you control gain 400 ATK and DEF.",
    condition = function(g) return #g:hand(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "infernity" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, atk = 400, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can send this face-up card from the field to the Graveyard to send all cards from your hand to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
