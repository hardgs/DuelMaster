-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4810585, "Ancient Warriors Saga - Defense of Changban", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "If your \"Ancient Warriors\" monster battles, your opponent cannot activate any Spell/Trap Cards until the end of the Damage Step. You can only use 1 of the following effects of \"Ancient Warriors Saga - Defense of Changban\" per turn, and only once that turn.\n\u{25cf} At the start of your opponent's Battle Ph",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "spelltrap", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ancient warriors" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
