-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19327348, "Dharc the Dark Charmer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Take control of 1 DARK monster your opponent controls, while this card remains face-up on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
