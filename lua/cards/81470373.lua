-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81470373, "Blackwing - Simoon the Poison Wind", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters and have this card in your hand: You can banish 1 other \"Blackwing\" monster from your hand; place 1 \"Black Whirlwind\" from your Deck face-up in your Spell & Trap Zone, then, either send this card to the GY, or immediately after this effect resolves, Normal Summon it withou",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
