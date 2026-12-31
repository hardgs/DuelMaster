-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10028593, "Reborn Tengu", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "left_field",
    description = "If this face-up card leaves the field: Special Summon 1 \"Reborn Tengu\" from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "reborn tengu" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
