-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66309175, "Predaplant Ambulomelides", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Fusion Summoned: You can add 1 \"Predaplant\" monster or 1 \"Predap\" Spell/Trap from your Deck, GY, or face-up Extra Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 monster your opponent controls with a Predator Counter or 1 monster you control; Tribute it, and if you do, Special Summon 1 \"Predaplant\" monster from your Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "predaplant" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
