-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30650147, "Vendread Reorigin", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster your opponent controls that has a Level; Tribute it, and if you do, Special Summon 1 \"Vendread Token\" (Zombie/DARK/ATK 0/DEF 0) with a Level equal to the Tributed monster's original Level. While the Token Special Summoned by this effect is on the field, you cannot Normal or ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Vendread", atk = 0, def = 0, level = 1, attribute = "DARK" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vendread" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
