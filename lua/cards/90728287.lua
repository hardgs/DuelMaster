-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90728287, "Ars Magna \"Philosophorum\"", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Target up to 3 \"Ars Magna\" monsters in your field or GY; banish them, then until the end of this turn, you can negate the effects of up to that many other face-up cards on the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "grave", who = "me", filter = { names = { "ars magna" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true, excludeSelf = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can banish this card from your GY; return 1 \"Power Patron\" Link Monster from your GY to the Extra Deck, then you can Special Summon it.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "power patron" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
