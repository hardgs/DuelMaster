-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31189536, "Vampire Awakening", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Vampire\" monster from your Deck, but destroy it during the End Phase of this turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vampire" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
