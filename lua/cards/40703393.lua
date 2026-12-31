-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40703393, "The Puppet Magic of Dark Ruler", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 Fiend-Type monster from your Graveyard. Remove from play monsters on your side of the field whose total Levels exactly equal the Level of the selected Fiend-Type monster. Then Special Summon the selected monster from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
