-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92607427, "Toy Parade", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "(This card is always treated as a \"Frightfur\" card.)\nTarget 1 DARK monster you control Special Summoned from the Extra Deck; for the rest of this turn, you cannot declare attacks except with that monster, also each time that monster destroys a monster by battle and sends it to the GY, it can attack ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "extra", "deck" }, who = "me", filter = { attribute = "DARK", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { attribute = "DARK", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
