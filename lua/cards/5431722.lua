-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5431722, "Dracotail Flame", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 face-up Spell on the field; negate its effects (until the end of this turn), then you can place 1 \"Dracotail\" card from your GY or banishment on the bottom of the Deck, except \"Dracotail Flame\", then draw 1 card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spell", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "banished", filter = { names = { "dracotail" } }, n = { min = 1, max = 1 } }, pos = "bottom" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
