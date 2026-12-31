-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67949763, "Corrupted Keys", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up Xyz Monster you control; Special Summon 3 \"Umbral Horror Mirage Tokens\" (Fiend-Type/DARK/Level 1/ATK ?/DEF 0). (When Summoned, each Token's ATK becomes equal to that Xyz Monster's current ATK. They cannot attack your opponent directly or be Tributed, except for a Tribute Summon.) Wh",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 3, name = "Umbral Horror Mirage Tokens", atk = 0, def = 0, level = 1, attribute = "DARK" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { isToken = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
