-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52105192, "Hidden Armory", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send the top card of your Deck to the GY; add 1 Equip Spell from your Deck or GY to your hand. You cannot Normal Summon/Set the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
