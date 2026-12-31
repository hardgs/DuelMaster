-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13604200, "Sage's Stone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control a face-up \"Dark Magician Girl\": Special Summon 1 \"Dark Magician\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "dark magician" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
