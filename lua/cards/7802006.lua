-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7802006, "Magical Plant Mandragola", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Place 1 Spell Counter on each face-up card on the field that you can place a Spell Counter on.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spell", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
