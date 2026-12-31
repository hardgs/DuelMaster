-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94933468, "Vain Betrayer", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When an opponent's Xyz Monster declares an attack: Activate this card by targeting the attacking monster. It cannot attack, also its effects are negated. While that monster is on the field, during each of your opponent's End Phases: Send the top 3 cards of the opponent's Deck to the Graveyard. When ",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
