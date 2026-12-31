-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15462014, "Hollow Giants", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate this card only if both players control a monster that was Special Summoned from the Extra Deck. Negate the effects of face-up monsters Special Summoned from the Extra Deck. If a monster(s) is destroyed by battle involving 2 monsters that were Special Summoned from the Extra Deck: Send this ",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = { "extra", "deck" }, filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
