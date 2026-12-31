-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66730191, "Sangen Kaimen", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Apply 1 of these effects, or if you activated this card during the Battle Phase, you can apply any of them, in sequence.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 Level 4 or lower FIRE Dragon monster from your Deck to your hand.", "Special Summon 1 FIRE Dragon monster from your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", attribute = "FIRE", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dragon", attribute = "FIRE", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
