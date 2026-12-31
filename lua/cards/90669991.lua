-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90669991, "Pineapple Blast", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When you Normal Summon a monster, if your opponent controls more monsters than you do: Destroy your opponent's monsters so that your opponent controls the same number of monsters as you (your opponent chooses which of their monsters are destroyed).",
    condition = function(g) return #g:monsters(g.opponent) > #g:monsters(g.player) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
