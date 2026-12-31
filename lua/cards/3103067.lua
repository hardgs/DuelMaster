-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3103067, "Attack Guidance Armor", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster declares an attack: Activate 1 of these effects; \u{25cf} Destroy the attacking monster.",
    condition = function(g) return (g.attack ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
