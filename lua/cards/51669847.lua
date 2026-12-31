-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51669847, "Plundered Power Patron Plane - Vidolia", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal 1 \"Power Patron\" monster in your Extra Deck; banish (face-down) 1 card from your hand, then add to your hand or Special Summon, 1 monster from your Deck that mentions that revealed monster's name (except in its once-per-turn restriction clause). Monsters your opponent controls lose 10",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, atk = -100, dur = "end_turn" })
    end,
  }
end)
