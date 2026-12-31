-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51510279, "Magikey Duo", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can target 1 Normal Monster or 1 \"Magikey\" monster in your GY; add it to your hand, then you can apply 1 of these effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "magikey" }, kind = "monster", isNormal = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion Summon 1 \"Magikey\" Fusion Monster from your Extra Deck in Defense Positio", "Ritual Summon 1 \"Magikey\" Ritual Monster from your hand in Defense Position, by " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "magikey" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
      end
      if opt == 2 then
        kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { names = { "magikey" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "monster" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
      end
    end,
  }
end)
