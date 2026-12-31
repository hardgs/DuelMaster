-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43708041, "Hazy Glory", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can send this face-up card from the field to the Graveyard to target 1 \"Hazy\" card in your Graveyard, except \"Hazy Glory\"; add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "hazy", "hazy glory" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
