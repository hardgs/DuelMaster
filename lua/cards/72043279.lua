-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72043279, "Supreme King's Castle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can Fusion Summon Fusion Monsters that must be Special Summoned with \"Dark Fusion\", with effects other than \"Dark Fusion\".",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "dark fusion" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "field" }, filter = { names = { "dark fusion" }, isFusion = true, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
