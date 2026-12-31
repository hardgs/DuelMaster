-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1045143, "Geargiano Mk-II", function(c)
  c:ignition{
    range = { "hand" },
    description = "When this card is Normal or Flip Summoned: You can Special Summon 1 \"Geargia\" monster from your hand or Graveyard in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "geargia" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
