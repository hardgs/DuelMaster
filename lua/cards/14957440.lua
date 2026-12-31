-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14957440, "Otoshidamashi", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "While you control a monster that is not a Tuner, your opponent's monsters cannot target this card for attacks. If a monster(s) is sent from the field to your opponent's GY: Place 1 Otoshidamashi Counter on this card, then Special Summon \"Otoshidamashi Tokens\" (Beast/EARTH/Level 1/ATK ?/DEF ?) up to ",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Otoshidamashi", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "otoshidamashi tokens" }, race = "Beast", attribute = "EARTH", kind = "monster", level = 1, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
