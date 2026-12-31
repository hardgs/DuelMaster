-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41925941, "Bark of Dark Ruler", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a Fiend-Type monster you control battles, during the Damage Step: Pay LP (in multiples of 100 points), then target the opponent's battling monster; that opponent's monster loses that much ATK and DEF, until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
