-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75946257, "Witch Doctor of Chaos", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Select 1 Monster Card from you or your opponent's Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
