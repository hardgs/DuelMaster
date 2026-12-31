-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21790410, "Inzektor Centipede", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an Equip Card(s) is sent to your Graveyard while equipped to this card (except during the Damage Step): You can add 1 \"Inzektor\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "inzektor" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
