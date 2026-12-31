-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71782404, "Red-Eyes Burn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up \"Red-Eyes\" monster(s) you control, except \"Red-Eyes B. Chick\", is destroyed by battle or card effect: Target 1 of those monsters; both players take damage equal to its original ATK.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
