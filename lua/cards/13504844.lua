-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13504844, "Gottoms' Emergency Call", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a face-up \"X-Saber\" monster is on the field: Target 2 \"X-Saber\" monsters in any Graveyard; Special Summon both to your side of the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { names = { "x-saber" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
