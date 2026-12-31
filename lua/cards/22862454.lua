-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22862454, "Proxy Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "If a card(s) you control would be destroyed by battle or card effect, you can destroy 1 of your monsters this card points to, instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
