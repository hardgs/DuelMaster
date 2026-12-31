-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100000101, "Ojamandala", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 1000 Life Points. Special Summon 1 \"Ojama Green\", \"Ojama Yellow\" and \"Ojama Black\" from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "ojama green", "ojama yellow", "ojama black" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
