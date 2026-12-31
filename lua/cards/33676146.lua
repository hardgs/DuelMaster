-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33676146, "Escapegoat", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a card or effect that targets a monster(s) you control, except a Token: You can Tribute 1 monster; Special Summon 1 \"Escapegoat Token\" (Beast/EARTH/Level 1/ATK 0/DEF 0) in Defense Position. If a non-Token monster(s) you control would be destroyed by battle or card effect",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Escapegoat", atk = 0, def = 0, level = 1, attribute = "EARTH", pos = "defense" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", isToken = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
