-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57809669, "Hecahands Tartaros", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Hecahands Tartaros\" once per turn); \u{25cf} If you control a \"Hecahands\" monster: You can target 1 Spell/Trap your opponent controls; return it to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion Summon 1 \"Hecahands\" Fusion Monster from your Extra Deck, by banishing it" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "hecahands" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "grave", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
