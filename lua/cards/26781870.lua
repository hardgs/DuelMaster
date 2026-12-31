-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26781870, "Fraud Freeze", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent Special Summons a monster(s) from the hand (except during the Damage Step): You can return to the hand all monsters your opponent controls that were Special Summoned from the hand. If neither player controls a \"Flower Cardian\" Synchro Monster, send this card to the Graveyard.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
