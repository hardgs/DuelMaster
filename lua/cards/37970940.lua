-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37970940, "Aussa the Earth Charmer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: While this card is face-up on the field, take control of 1 EARTH monster your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
