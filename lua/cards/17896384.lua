-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17896384, "Arcane Barrier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a face-up Spellcaster monster(s) on the field is destroyed, place 1 Spell Counter on this card (max. 4).",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can send this card and 1 face-up Spellcaster monster you control to the GY; draw 1 card for each Spell Counter that was on this card.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { race = "Spellcaster", kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
