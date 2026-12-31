-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56870908, "Yum\u{2606}Yum\u{2606}Yummys", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time 2 or more \"Yummy\" monsters are Special Summoned to your field at the same time, you gain 500 LP, and if you do, your opponent loses 500 LP. You can pay 500 LP, then target 2 face-up monsters on the field including a \"Yummy\u{2605}Snatchy\"; send both to the GY, and if you do, Special Summon 1 \"Yum",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "yummy\u{2605}snatchy" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "yummy" }, kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "extraSummon", kind = "link", sel = { t = "search", who = "me", where = "extra", filter = { names = { "yummy" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
