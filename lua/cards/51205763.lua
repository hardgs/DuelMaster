-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51205763, "Krawler Glial", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "FLIP: You can Special Summon 1 \"Krawler\" monster from your hand or GY, in face-up Attack Position or face-down Defense Position, except \"Krawler Glial\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "krawler" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this face-up card in its owner's control leaves the field because of an opponent's card effect: You can Special Summon 2 \"Krawler\" monsters with different names from your Deck in face-down Defense Position, except \"Krawler Glial\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "krawler", "krawler glial" }, kind = "monster", faceUp = false }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
