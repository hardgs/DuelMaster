-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70914287, "Kuribabylon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains 300 ATK/DEF for each \"Kuriboh\" monster you control and in your GY. You can only use 1 of the following effects of \"Kuribabylon\" per turn, and only once that turn.\n\u{25cf} If you have more monsters in your GY than your opponent: You can Special Summon this card from your hand.\n\u{25cf} During your Main or B",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "kuribah", "kuribee", "kuriboo", "kuribeh", "kuriboh" }, kind = "monster" }, n = { min = 5, max = 5 } }, pos = "attack" })
    end,
  }
end)
