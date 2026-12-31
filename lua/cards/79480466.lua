-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79480466, "Bazoo the Soul-Devourer", function(c)
  c:ignition{
    range = { "monster" },
    description = "If the last material(s) is detached from this card (except during the Damage Step): You can target 3 cards in the GY(s); attach them to this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = {} })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
