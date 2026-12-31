-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11510448, "Zoodiac Tigermortar", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card, then target 1 Xyz Monster you control and 1 \"Zoodiac\" monster in your Graveyard; attach that \"Zoodiac\" monster to that Xyz Monster as Xyz Material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "zoodiac" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
