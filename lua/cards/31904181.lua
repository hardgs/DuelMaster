-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31904181, "The Six Samurai - Nisashi", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control a face-up \"Six Samurai\" monster with a different name, this card can attack twice during each Battle Phase.",
    props = { "attack_twice" },
  }
  c:ignition{
    range = { "monster" },
    description = "If this card would be destroyed, you can destroy another face-up \"Six Samurai\" monster you control instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "six samurai" }, kind = "monster", faceUp = true, excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
