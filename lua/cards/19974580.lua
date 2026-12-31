-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19974580, "Iron Chain Dragon", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can remove from play all \"Iron Chain\" monsters from your Graveyard to have this card gain 200 ATK for each card removed, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "iron chain" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "When this card inflicts Battle Damage to your opponent, send the top 3 cards of your opponent's Deck to the Graveyard.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
