-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71808988, "Blue-Eyes Toon Ultimate Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can add 1 \"Toon\" card, or 1 card that mentions a \"Toon\" card by name, from your GY to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "toon" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If your Toon monster is attacked, during damage calculation: You can banish it until the end of the Damage Step.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
