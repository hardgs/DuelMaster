-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7092142, "Torrential Reborn", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "battle_destroyed",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a face-up WATER monster you control is destroyed by battle or by a card effect and sent to the Graveyard: Special Summon the monsters destroyed and sent from the field to your Graveyard at that time, then inflict 500 damage to your opponent for each of those Special Summoned monsters.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ attribute = "WATER", kind = "monster", faceUp = true }, g.event.card, g)) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
