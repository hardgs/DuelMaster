-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55285840, "Time Thief Redoer", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, during the Standby Phase: You can attach the top card of your opponent's Deck to this card as material. (Quick Effect): You can detach up to 3 different types of materials from this card, then apply the following effect(s) depending on what was detached.\n\u{25cf} Monster: Banish this card un",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
