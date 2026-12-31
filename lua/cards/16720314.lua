-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16720314, "Smile Potion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls a monster whose current ATK is higher than its original ATK, while you control no monsters: Draw 2 cards.",
    condition = function(g) return #g:monsters(g.player) == 0 and #kit.candidates({ t = "cards", who = "opponent", where = "field", filter = { kind = "monster" } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
