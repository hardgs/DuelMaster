-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83286340, "War Rock Fortia", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your EARTH Warrior monster battles, after damage calculation: You can add 1 \"War Rock\" card from your Deck to your hand, except \"War Rock Fortia\", then all \"War Rock\" monsters you currently control gain 200 ATK until the end of your opponent's turn.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "war rock" }, race = "Rock" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "war rock fortia", "war rock" }, race = "Rock", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from your Monster Zone to your GY by an opponent's card effect: You can Special Summon 1 Level 5 or higher \"War Rock\" monster from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "war rock" }, race = "Rock", kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
