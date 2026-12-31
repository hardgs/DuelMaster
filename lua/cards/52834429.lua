-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52834429, "The Weather Auroral Canvas", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "\"The Weather\" Effect Monsters in your Main Monster Zones of this card's column and its adjacent columns gain this effect.\n\u{25cf} When exactly 1 card is added to one player's hand (except during the Damage Step): You can banish this card; banish the added card, and if you do, that player draws 1 card.\nYou",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
