-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95254840, "Last Minute Cancel", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When an opponent's monster declares an attack while you control an Attack Position monster(s): Change all monsters you control to Defense Position. For the rest of this turn after this card resolves, return any face-up \"Performapal\" monster you control that is destroyed by battle or card effect to t",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "performapal" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
