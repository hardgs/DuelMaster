-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46382143, "Numeron Creation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "(This card is always treated as a \"Galaxy-Eyes\" card.)\nIf 3 or more LIGHT Dragon monsters with 3000 or more original ATK are on the field: Special Summon 1 \"Number\" Dragon Xyz Monster from your Extra Deck, then attach this card on the field to it as material. You can only apply this effect of \"Numer",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "number" }, race = "Dragon", kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
