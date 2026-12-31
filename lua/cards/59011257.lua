-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59011257, "Fallin' Cheatah", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If a monster(s) is Special Summoned to your opponent's field, while this card is in the Monster Zone: Target 1 of them; give control of this card to that monster's controller, also that monster cannot be Tributed nor used as material for a Fusion, Synchro, Xyz or Link Summon while this monster is fa",
    condition = function(g) return true end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
