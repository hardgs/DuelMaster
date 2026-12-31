-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34566435, "Edge Imp Frightfuloid", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Frightfur\" card.)\nYou can target 1 \"Frightfur\" Fusion Monster you control or in your Graveyard; this card's ATK and DEF each become equal to the original ATK and DEF of that monster, until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "frightfur" }, kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
