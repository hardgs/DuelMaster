-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38960450, "Armory Call", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 Equip Spell from your Deck to your hand, then you can equip it to 1 appropriate monster you control.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
