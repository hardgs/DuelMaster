-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42172465, "World Reassembly", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"World Legacy\" monster from your hand or Deck, but destroy it during the End Phase of the next turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "world legacy" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
