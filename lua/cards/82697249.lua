-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82697249, "Number 59: Crooked Cook", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control no other cards on the field, this card is unaffected by other cards' effects.",
    props = { "indestructible_effect" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 Xyz Material from this card; destroy as many other cards you control as possible, then this card gains 300 ATK until the end of this turn for each monster destroyed by this effect and sent to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
