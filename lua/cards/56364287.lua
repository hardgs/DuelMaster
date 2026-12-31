-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56364287, "Cyber Dragon Herz", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card's name becomes \"Cyber Dragon\" while on the field or in the GY. You can only use 1 of the following effects of \"Cyber Dragon Herz\" per turn, and only once that turn.\n\u{25cf} If this card is Special Summoned: You can make this card's Level become 5 until the end of this turn, also, you cannot Spec",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, value = 5, dur = "end_turn" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "cyber dragon" }, race = "Dragon" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
