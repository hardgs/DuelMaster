-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35552985, "Fiendsmith's Sanct", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no face-up monsters, or the only face-up monsters you control are LIGHT Fiend monsters: Special Summon 1 \"Fiendsmith Token\" (Fiend/LIGHT/Level 1/ATK 0/DEF 0), also you cannot declare attacks for the rest of this turn, except with Fiend monsters. If a face-up \"Fiendsmith\" monster(s) yo",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Fiendsmith", atk = 0, def = 0, level = 1, attribute = "LIGHT" })
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
