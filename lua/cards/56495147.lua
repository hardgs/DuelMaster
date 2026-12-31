-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56495147, "Swordsoul of Taia", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 \"Swordsoul\" card or 1 Wyrm monster from your GY; Special Summon 1 \"Swordsoul Token\" (Wyrm/Tuner/WATER/Level 4/ATK 0/DEF 0).",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "swordsoul" }, race = "Wyrm", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Swordsoul", atk = 0, def = 0, level = 4, attribute = "WATER" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as Synchro Material: You can send 1 \"Swordsoul\" card or 1 Wyrm monster from your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "swordsoul" }, race = "Wyrm", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
