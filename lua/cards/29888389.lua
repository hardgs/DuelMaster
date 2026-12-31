-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29888389, "Gishki Shadow", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card; add 1 \"Gishki\" Ritual Spell Card from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gishki" }, kind = "spell", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
