-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47297616, "Light and Darkness Dragon", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed and sent to the Graveyard: Target 1 monster in your Graveyard (if possible); destroy all cards you control, also Special Summon that monster (if any).",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
