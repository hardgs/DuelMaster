-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12644061, "Advanced Dark", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "All \"Crystal Beast\" monsters on the field and in the GY become DARK. If an \"Ultimate Crystal\" monster attacks, negate the effects of the attack target during that Battle Phase. During damage calculation, if a \"Crystal Beast\" monster you control battles and you would take damage: You can send 1 \"Crys",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "deck", "grave" }, who = "me", filter = { names = { "crystal beast" }, race = "Beast", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
