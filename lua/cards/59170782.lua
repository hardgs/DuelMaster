-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59170782, "Mermail Abysstrite", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "When this card is destroyed and sent to the Graveyard: You can target 1 \"Mermail\" monster in your Graveyard, except \"Mermail Abysstrite\"; Special Summon that target.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "mermail", "mermail abysstrite" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
