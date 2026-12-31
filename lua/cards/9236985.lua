-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9236985, "Gishki Photomirror", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can be used to Ritual Summon any \"Gishki\" Ritual Monster. You must also pay Life Points equal to the Level of the Ritual Summoned monster x 500 (when this card resolves).",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "ritual", sel = { t = "search", who = "me", where = "hand", filter = { names = { "gishki" }, kind = "monster", isRitual = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "hand", "field" }, filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
