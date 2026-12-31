-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12247206, "Inferno Reckless Summon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "When exactly 1 monster with 1500 or less ATK is Special Summoned to your field while your opponent controls a face-up monster: Special Summon as many monsters as possible with the same name as the Summoned monster, from your hand, Deck, and Graveyard, in Attack Position, also your opponent Special S",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
