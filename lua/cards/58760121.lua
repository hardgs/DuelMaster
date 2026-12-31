-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58760121, "Worm Falco", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Change all face-up Reptile-Type \"Worm\" monsters you control to face-down Defense Position, except this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "worm" }, race = "Reptile", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
