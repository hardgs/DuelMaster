-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3900605, "Absorbing Jar", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Destroy all Set Spell/Trap Cards on the field, then each player draws 1 card for each of the cards they controlled that was destroyed by this effect.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "both" })
    end,
  }
end)
