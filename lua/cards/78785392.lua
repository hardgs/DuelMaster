-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78785392, "Flower Gathering", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 4 \"Flower Cardian\" monsters with 100 ATK and different names from your Deck in Attack Position, but they have their effects negated, also they cannot be Tributed for a Tribute Summon. You cannot Normal or Special Summon other monsters during the turn you activate this card, except \"Fl",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "flower cardian" }, kind = "monster", atk = 100 }, n = { min = 4, max = 4 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "flower cardian" }, kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
