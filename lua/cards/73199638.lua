-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73199638, "Call of the Atlanteans", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Target 3 Level 3 or lower Sea Serpent-Type monsters in your Graveyard; Special Summon all 3 of them. You cannot Special Summon any other monsters during the turn you activate this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Sea Serpent", kind = "monster", levelMax = 3 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
