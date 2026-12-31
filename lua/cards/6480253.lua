-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6480253, "Wroughtweiler", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle and sent to the Graveyard: Target 1 \"Elemental HERO\" card and 1 \"Polymerization\" in your Graveyard; add both those targets to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "elemental hero", "polymerization" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
