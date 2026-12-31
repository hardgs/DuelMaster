-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69811710, "Girsu, the Orcust Mekk-Knight", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can send 1 \"Orcust\" or \"World Legacy\" card from your Deck to the GY, then, if there are 2 or more other cards in this card's column, treat this card as a Tuner this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "orcust", "world legacy" } }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no other monsters: You can Special Summon 1 \"World Legacy Token\" (Machine/DARK/Level 1/ATK 0/DEF 0) to both players' fields in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "World Legacy", atk = 0, def = 0, level = 1, attribute = "DARK", pos = "defense" })
    end,
  }
end)
