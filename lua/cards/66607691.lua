-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66607691, "Photon Generator Unit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Tribute 2 \"Cyber Dragons\". Special Summon 1 \"Cyber Laser Dragon\" from your hand, Deck, or Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "cyber laser dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
