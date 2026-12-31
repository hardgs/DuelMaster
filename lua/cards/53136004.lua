-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53136004, "Emperor of Prophecy", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish both 1 face-up Spellcaster-Type monster you control, except this card, and 1 \"Spellbook\" card from your Graveyard to target 1 face-up monster your opponent controls; take control of that target until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
end)
