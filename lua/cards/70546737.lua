-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70546737, "Umbral Horror Will o' the Wisp", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned: You can target 1 \"Umbral Horror\" monster you control or in your Graveyard, except this card; this card's Level becomes the current Level of that monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "umbral horror" }, kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this Attack Position card is destroyed by battle and sent to the Graveyard, and was in face-up Attack Position at the start of the Damage Step: Destroy the monster that destroyed this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
