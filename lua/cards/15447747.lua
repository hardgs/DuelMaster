-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15447747, "Prank-Kids Plan", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase: You can activate this effect; immediately after this effect resolves, Link Summon 1 \"Prank-Kids\" Link Monster using \"Prank-Kids\" monsters you control as material. When an opponent's monster declares an attack: You can banish this card from your GY; shuffle any number of \"Prank",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "link", sel = { t = "search", who = "me", where = "extra", filter = { names = { "prank-kids" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = -100, dur = "end_turn" })
    end,
  }
end)
