-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55763552, "Dragon Piper", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Destroy all face-up \"Dragon Capture Jar\"(s) on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "dragon capture jar" }, race = "Dragon", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
