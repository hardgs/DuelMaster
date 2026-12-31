-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45939611, "Little Fairy", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Up to twice per turn: You can send 1 card from your hand to the Graveyard; increase this card's Level by 1.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
