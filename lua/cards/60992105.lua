-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60992105, "Blackfeather Darkrage Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when you take damage: You can send up to 5 cards from the top of your Deck to the Graveyard, then if any monsters were sent to the Graveyard by this effect, this card gains 400 ATK.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 5 } } })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
    end,
  }
end)
