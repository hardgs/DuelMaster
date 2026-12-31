-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62000467, "Gladiator Beast Dragases", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the end of the Battle Phase, if this card battled: You can return this card to the Extra Deck; Special Summon 2 \"Gladiator Beast\" monsters with different names from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
