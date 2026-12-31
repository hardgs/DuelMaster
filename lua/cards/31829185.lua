-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31829185, "Dark Necrofear", function(c)
  c:ignition{
    range = { "grave" },
    description = "During the End Phase, if this card is in your GY because it was destroyed in your Monster Zone by an opponent's card and sent there this turn: Target 1 face-up monster your opponent controls; equip this card to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
