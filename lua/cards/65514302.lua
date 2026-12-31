-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65514302, "Magnet Bonding", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase: Activate 1 of these effects (but you can only use each effect of \"Magnet Bonding\" once per turn); \u{25cf} Add 1 \"Conduction Warrior Linear Magnum Plus Minus\" or 1 Level 4 or lower \"Magnet Warrior\" monster from your Deck to your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 Level 8 \"Magna Warrior\" monster from your Deck to your hand.", "Fusion Summon 1 Rock Fusion Monster from your Extra Deck, by shuffling Rock mons" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "magna warrior" }, race = "Warrior", kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { race = "Rock", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "grave", "hand", "monster" }, filter = { race = "Rock", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
