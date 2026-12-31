-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54423935, "Raidraptor Replica", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Raidraptor\" monster you control; Special Summon 1 monster with the same name from your Deck, and if you do, as long as you control the face-up Special Summoned monster, monsters your opponent controls cannot target the targeted monster for attacks, also your opponent cannot target the targ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "raidraptor" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
