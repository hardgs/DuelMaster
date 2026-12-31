-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28506708, "Worm Call", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if your opponent controls a monster and you control no monsters, you can Special Summon 1 Reptile-Type \"Worm\" monster from your hand in face-down Defense Position.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "worm" }, race = "Reptile", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
