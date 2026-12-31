-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31123642, "ZS - Utopic Sage", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 2 materials from this card; Special Summon 1 \"ZW -\" or \"ZS -\" monster from your Deck, also for the rest of this turn, you can only attack with \"Number\" monsters, and you cannot Special Summon from the Extra Deck, except Xyz Monsters.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "zw -", "zs -" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Utopia\" or \"Utopic\" Xyz Monster(s) you control whose original Attribute is LIGHT would be destroyed by battle or card effect, except \"ZS - Utopic Sage\", you can banish this card from your field or GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
