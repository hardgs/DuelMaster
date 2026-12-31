-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63595262, "Unicorn Beacon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 removed from play Level 5 or lower Beast-Type or Winged Beast-Type monster. Remove from play 1 card in your hand and Special Summon the selected monster in Attack Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
