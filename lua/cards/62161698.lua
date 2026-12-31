-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62161698, "Illusion Balloons", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If a monster(s) was destroyed during this turn, while you controlled it: Excavate the top 5 cards of your Deck, then you can Special Summon 1 excavated \"Performapal\" monster, also shuffle the rest back into your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "performapal" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
